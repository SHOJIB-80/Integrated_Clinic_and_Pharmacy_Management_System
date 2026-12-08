/* Progressive presentation enhancements; no application requests or data storage. */
(() => {
  'use strict';
  const sidebar = document.querySelector('.clinic-sidebar');
  const menu = document.querySelector('.clinic-menu');
  if (sidebar && menu) {
    sidebar.classList.add('has-menu');
    menu.hidden = false;
    menu.addEventListener('click', () => {
      const open = sidebar.classList.toggle('is-open');
      menu.setAttribute('aria-expanded', String(open));
      if (open) sidebar.querySelector('.clinic-nav a')?.focus();
    });
    document.addEventListener('keydown', event => {
      if (event.key === 'Escape' && sidebar.classList.contains('is-open')) {
        sidebar.classList.remove('is-open'); menu.setAttribute('aria-expanded','false'); menu.focus();
      }
    });
  }
  document.querySelectorAll('.clinic-content table').forEach(table => {
    if (!table.parentElement.classList.contains('table-container') && !table.parentElement.classList.contains('ui-table-scroll')) {
      const wrapper = document.createElement('div'); wrapper.className = 'ui-table-scroll';
      table.before(wrapper); wrapper.append(table);
    }
    const wrapper = table.parentElement;
    wrapper.tabIndex = 0; wrapper.setAttribute('role','region'); wrapper.setAttribute('aria-label','Scrollable data table');
    table.querySelectorAll('th').forEach(th => { if (!th.hasAttribute('scope')) th.scope = 'col'; });
    table.querySelectorAll('td').forEach(td => {
      const text = td.textContent.trim();
      if (td.children.length || !/^(active|inactive|admin|receptionist|doctor|pharmacist|leave|special hours)$/i.test(text)) return;
      const badge = document.createElement('span'); badge.className = 'ui-badge ' + text.toLowerCase().replace(/ /g,'-'); badge.textContent = text; td.replaceChildren(badge);
    });
  });
  document.querySelectorAll('.welcome label:not([for])').forEach((label,index) => {
    if (label.querySelector('input,select,textarea')) return;
    let next = label.nextElementSibling;
    while(next && next.tagName === 'BR') next = next.nextElementSibling;
    if (next && next.matches('input:not([type=hidden]),select,textarea')) {
      if (!next.id) next.id = 'clinic-field-' + index;
      label.htmlFor = next.id;
    }
  });
})();
/* Accessible password visibility, without changing submission fields. */
(() => {document.querySelectorAll('input[type="password"]').forEach((field,i)=>{const button=document.createElement('button');button.type='button';button.className='password-toggle';button.textContent='Show';button.setAttribute('aria-label','Show password');if(!field.id)field.id='password-visibility-'+i;button.setAttribute('aria-controls',field.id);field.after(button);button.addEventListener('click',()=>{const show=field.type==='password';field.type=show?'text':'password';button.textContent=show?'Hide':'Show';button.setAttribute('aria-label',show?'Hide password':'Show password');});});})();
