-- Run after content.sql.
alter table public.catering_sets add column if not exists image text, add column if not exists image_alt text;
update public.catering_sets set image='images/food2.jpg', image_alt='Sweet & Sour Pork' where type='Regular' and code='Menu A';
update public.catering_sets set image='images/food1.jpg', image_alt='Chicken Curry' where type='Regular' and code='Menu B';
update public.catering_sets set image='images/beef.jpg', image_alt='Beef Mushroom' where type='Regular' and code='Menu C';
update public.catering_sets set image='images/humba.jpg', image_alt='Pork Humba' where type='Regular' and code='Menu D';
update public.catering_sets set image='images/lumpia.jpg', image_alt='Shanghai Rolls' where type='Regular' and code='Menu E';
update public.catering_sets set image='images/cordon-bleu.jpg', image_alt='Chicken Cordon Bleu' where type='Special' and code='Menu A';
update public.catering_sets set image='images/food4.jpg', image_alt='Shanghai Rolls' where type='Special' and code='Menu B';
update public.catering_sets set image='images/sotanghon.jpg', image_alt='Sotanghon Guisado' where type='Special' and code='Menu C';
update public.catering_sets set image='images/beef-steak.jpg', image_alt='Beef Steak' where type='Special' and code='Menu D';
