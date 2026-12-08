# V5 media asset report

## Selected V5 assets

V5 uses local assets and does not depend on remote image or video URLs.

| Asset | Placement | Treatment and purpose |
|---|---|---|
| `assets/images/v5/doctor-stethoscope.webp` | Public homepage; staff sign-in visual | Illustrative clinician imagery; not identified as a real clinic staff member. |
| `assets/images/v5/consultation-doctor.webp` | About page | Editorial healthcare image with a caption identifying it as illustrative. |
| `assets/images/v5/pharmacy-exterior-reference.webp` | Pharmacy information page | Clearly captioned as a reference image, not the clinic’s premises. |
| `assets/videos/v5/pharmacy-process.mp4` | Pharmacy information page | Silent illustrative footage, user-initiated with native controls and `preload="none"`. |
| `assets/images/v5/pharmacy-process-poster.jpg` | Pharmacy video poster | Local poster displayed before playback. |
| `assets/images/v5/favicon.svg` | Public layout and sign-in | Local site mark, linked through dynamic `BASE_URL`. |
| `assets/images/v5/pharmacy-medicines.webp` | Not currently used | Retained local asset; not placed in the interface because the application has no medicine inventory feature. |

The pharmacy page explicitly says the images and footage do not establish this clinic’s premises, services, processes, or medicine availability. The video is not autoplayed and does not imply a real clinic workflow.

## Original archive inventory

The supplied project’s `assets/images/` folder also contains these source items. They remain in the project to avoid breaking existing references:

- `1132796112564363422.jpg`
- `Front view doctor holding stethoscope _ Premium Photo.jpg`
- `Mayo Clinic Study Finds Nerve Damage After Hip Surgery May Be Due to Inflammation - Mayo Clinic News Network.jpg`
- `Médico cirujano  _ Cirugía aesthetic.jpg`
- `Nurse's station!.jpg`
- `Radiologist jobs in India.jpg`
- `download.jpg`, `download (1).jpg`, `download (2).jpg`, and `download (3).jpg`
- `pexels-etatics-inc-252430999-16051964.jpg`
- `pharmacy front design eka, clean minimal exterior _.jpg`
- `clinic-illustration.svg` and `pharmacy-illustration.svg`
- `164369-830461279_medium.mp4`, `197486-905015022_medium.mp4`, `5449-183788666_medium.mp4`, `7033928-uhd_3840_2160_25fps.mp4`, `7214672-hd_720_1280_25fps.mp4`, and `8666761-uhd_4096_2160_25fps.mp4`

The above original photos and videos are not newly placed in the V5 public pages. Their filenames alone do not establish their subject suitability, licensing, or provenance. The redesign uses the V5-selected assets listed above instead of force-fitting every archive item.

## Optimization, provenance, and privacy

The V5 project adds local WebP still images and a compact local MP4. No external hotlinks are required. This report does not claim a particular compression ratio or a measured optimization pass. The original archive files are retained rather than destructively overwritten.

The project does not include a complete rights or creator record for the media. The intended illustrative captions and privacy boundaries are documented in the interface, but image/video redistribution rights were not independently certified by this report. Confirm the appropriate usage rights before public or commercial deployment.

No patient information appears in the selected images or screenshots. The real doctor directory remains database-driven. Synthetic QA doctor records were used only in the isolated test database and were removed after capture.
