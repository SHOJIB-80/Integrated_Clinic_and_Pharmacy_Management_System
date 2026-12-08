<?php
require_once __DIR__.'/../../includes/session.php';
require_once __DIR__.'/../../config/app.php';
require_once __DIR__.'/../../includes/schedule_helpers.php';
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
require_once __DIR__.'/../../config/database.php';
$conn->query("SET time_zone = '+06:00'");
$conn->query("SELECT 1 FROM patient_accounts LIMIT 0");
function vq($sql,...$args){global $conn;$s=$conn->prepare($sql);if($args){$types='';foreach($args as $v)$types.=is_int($v)?'i':'s';$s->bind_param($types,...$args);} $s->execute();return $s;}
function vr($sql,...$args){$s=vq($sql,...$args);$r=$s->get_result()->fetch_all(MYSQLI_ASSOC);$s->close();return $r;}
function vo($sql,...$args){return vr($sql,...$args)[0]??null;}
function vi($sql,...$args){$s=vq($sql,...$args);$id=$s->insert_id;$s->close();return $id;}
function ve($s){return htmlspecialchars((string)$s,ENT_QUOTES|ENT_SUBSTITUTE,'UTF-8');}
function vu($p='home',$extra=[]){return BASE_URL.'/modules/v6/index.php?'.http_build_query(['page'=>$p]+$extra);}
function fail($s){throw new DomainException($s);}
function need($x,$msg='Action not permitted.'){if(!$x)fail($msg);}
function txt($k,$max=500){$v=trim((string)($_POST[$k]??''));need($v!==''&&strlen($v)<=$max,'Please complete valid fields.');return $v;}
function num($k,$max=1000000){$v=filter_var($_POST[$k]??null,FILTER_VALIDATE_INT,['options'=>['min_range'=>1,'max_range'=>$max]]);need($v!==false,'Invalid quantity or selection.');return $v;}
function cents($v){need(preg_match('/^\d{1,9}(\.\d{1,2})?$/D',(string)$v),'Invalid amount.');$p=explode('.',(string)$v);return (int)$p[0]*100+(int)str_pad($p[1]??'',2,'0');}
function money($c){return sprintf('%d.%02d',intdiv($c,100),$c%100);}
function tx($f){global $conn;$conn->begin_transaction();try{$r=$f();$conn->commit();return $r;}catch(Throwable $e){$conn->rollback();throw $e;}}
function csrf(){return $_SESSION['v6_csrf']??=bin2hex(random_bytes(32));}
function token(){echo '<input type="hidden" name="csrf" value="'.ve(csrf()).'">';$n=bin2hex(random_bytes(16));$_SESSION['v6_requests'][$n]=time();if(count($_SESSION['v6_requests'])>2048)$_SESSION['v6_requests']=array_slice($_SESSION['v6_requests'],-2048,null,true);echo '<input type="hidden" name="request" value="'.$n.'">';}
function consume6(){ $n=$_POST['request']??'';need(is_string($n)&&isset($_SESSION['v6_requests'][$n])&&time()-$_SESSION['v6_requests'][$n]<3600,'This form was already submitted or expired. Try again.');unset($_SESSION['v6_requests'][$n]);}
function audit6($a,$id=null){global $staff,$patient;vi('INSERT INTO v6_audit(staff_id,patient_id,action,entity_id) VALUES(?,?,?,?)',$staff['user_id']??null,$patient['patient_id']??null,$a,$id);vi('INSERT INTO audit_logs(user_id,action,entity_type,entity_id,description,ip_address) VALUES(?,?,?,?,?,?)',$staff['user_id']??null,'V6_'.strtoupper($a),'v6',$id,'V6 workflow event',$_SERVER['REMOTE_ADDR']??null);}
$staff=isset($_SESSION['user_id'])?vo("SELECT user_id,username,role FROM users WHERE user_id=? AND status='active'",(int)$_SESSION['user_id']):null;
$patient=isset($_SESSION['v6_patient'])?vo("SELECT a.id,a.patient_id,a.email,p.full_name FROM patient_accounts a JOIN patients p ON p.patient_id=a.patient_id WHERE a.id=? AND a.active=1 AND p.status='active'",(int)$_SESSION['v6_patient']):null;
if(isset($_SESSION['v6_last'])&&time()-$_SESSION['v6_last']>1800){unset($_SESSION['v6_patient']);$patient=null;} if($patient)$_SESSION['v6_last']=time();
// Staff context wins if an existing staff login is active.
if($staff)$patient=null;
$role=$staff['role']??($patient?'patient':'guest');
$doctor=$role==='doctor'?vo('SELECT doctor_id FROM doctors WHERE user_id=?',(int)$staff['user_id']):null;
function allow(...$roles){global $role;need(in_array($role,$roles,true));}
function rate($kind){$bucket=hash('sha256',$kind.'|'.($_SERVER['REMOTE_ADDR']??'local'));vq('INSERT INTO v6_rate_limits(bucket,attempts,expires_at) VALUES(?,1,DATE_ADD(NOW(),INTERVAL 15 MINUTE)) ON DUPLICATE KEY UPDATE attempts=IF(expires_at<NOW(),1,attempts+1),expires_at=IF(expires_at<NOW(),DATE_ADD(NOW(),INTERVAL 15 MINUTE),expires_at)',$bucket);need((int)vo('SELECT attempts FROM v6_rate_limits WHERE bucket=?',$bucket)['attempts']<=15,'Too many attempts. Try again later.');}
function slots6($did,$date,$exclude=0){global $conn; if(!sched_parse_date($date)||$date<date('Y-m-d')||$date>date('Y-m-d',strtotime('+90 days')))return [];$d=vo("SELECT d.* FROM doctors d JOIN users u ON u.user_id=d.user_id WHERE d.doctor_id=? AND u.status='active' AND u.role='doctor'",$did);if(!$d)return [];$a=doctor_get_availability($conn,$did,$date);if(!$a['available'])return [];$booked=vr("SELECT start_time,end_time FROM appointments WHERE doctor_id=? AND visit_date=? AND id<>? AND status NOT IN ('cancelled','no_show')",$did,$date,$exclude);if(count($booked)>=$a['daily_limit'])return [];$duration=max(1,(int)$d['default_consultation_minutes']);$out=[];foreach($a['windows'] as $w){$start=sched_time_to_minutes($w['start']);$end=sched_time_to_minutes($w['end']);$count=0;foreach($booked as $b)if($b['start_time']>=$w['start']&&$b['start_time']<$w['end'])$count++;if($w['limit']!==null&&$count>=$w['limit'])continue;for($i=$start;$i+$duration<=$end;$i+=$duration){$t=sprintf('%02d:%02d:00',intdiv($i,60),$i%60);$e=sprintf('%02d:%02d:00',intdiv($i+$duration,60),($i+$duration)%60);if(strtotime("$date $t")<=time())continue;$ok=true;foreach($w['breaks'] as [$bs,$be])if($t<$be&&$e>$bs)$ok=false;foreach($booked as $b)if($t<$b['end_time']&&$e>$b['start_time'])$ok=false;if($ok)$out[$t]=$e;}}return $out;}
function form6($action){echo '<form method="post" class="v6-form">';token();echo '<input type="hidden" name="action" value="'.ve($action).'">';}
function field6($name,$label,$type='text',$value='',$extra=''){echo '<label>'.ve($label).'<input name="'.ve($name).'" type="'.ve($type).'" value="'.ve($value).'" required '.$extra.'></label>';}
function select6($name,$label,$rows,$key,$value){echo '<label>'.ve($label).'<select name="'.ve($name).'" required>';foreach($rows as $r)echo '<option value="'.ve($r[$key]).'">'.ve($r[$value]).'</option>';echo '</select></label>';}
function button6($label){echo '<button class="v6-btn" type="submit">'.ve($label).'</button></form>';}
function hidden6($name,$value){echo '<input type="hidden" name="'.ve($name).'" value="'.ve($value).'">';}
function table6($rows){if(!$rows){echo '<p class="v6-empty">No records yet.</p>';return;}echo '<div class="v6-scroll"><table><thead><tr>';foreach(array_keys($rows[0]) as $k)echo '<th>'.ve(ucwords(str_replace('_',' ',$k))).'</th>';echo '</tr></thead><tbody>';foreach($rows as $r){echo '<tr>';foreach($r as $v)echo '<td>'.ve($v).'</td>';echo '</tr>';}echo '</tbody></table></div>';}
