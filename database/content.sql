-- Run once in the Supabase SQL Editor. Visitors can only read these tables.
create table public.menu_items (id bigint generated always as identity primary key, category text, name text, price int, sort int);
alter table public.menu_items enable row level security;
grant select on public.menu_items to anon;
create policy "public read" on public.menu_items for select to anon using (true);
insert into public.menu_items (category,name,price,sort) values
('Breakfast','Tapsilog',115,0),
('Breakfast','Tosilog',105,1),
('Breakfast','Longsilog',105,2),
('Breakfast','Hotsilog',105,3),
('Breakfast','Cornsilog',115,4),
('Breakfast','Hamsilog',105,5),
('Soup','Bulalo (medium)',345,6),
('Soup','Bulalo (large)',455,7),
('Soup','Tinolang isda',155,8),
('Soup','Tinolang manok',175,9),
('Soup','Sinigang na isda',155,10),
('Soup','Sinigang na hipon',165,11),
('Soup','Lomi',165,12),
('Soup','Sotanghon soup',145,13),
('Combo meals (with rice and drink)','Beef steak',175,14),
('Combo meals (with rice and drink)','Roast beef',175,15),
('Combo meals (with rice and drink)','Roast pork',165,16),
('Combo meals (with rice and drink)','Grilled pork chop',155,17),
('Combo meals (with rice and drink)','Sizzling sisig',165,18),
('Value meals (with rice)','Beef steak',165,19),
('Value meals (with rice)','Roast beef',165,20),
('Value meals (with rice)','Grilled pork chop',145,21),
('Value meals (with rice)','Sizzling sisig',155,22);

create table public.catering_sets (id bigint generated always as identity primary key, type text, code text, dishes text[], sort int);
alter table public.catering_sets enable row level security;
grant select on public.catering_sets to anon;
create policy "public read" on public.catering_sets for select to anon using (true);
insert into public.catering_sets (type,code,dishes,sort) values
('Regular','Menu A',array['Beef Steak','Sweet & Sour Pork','Chop Suey','Shanghai Rolls / Sotanghon Guisado','Vegetable Salad'],0),
('Regular','Menu B',array['Beef Steak','Chicken Curry','Four Seasons','Shanghai Rolls / Bam-i','Vegetable Salad'],1),
('Regular','Menu C',array['Beef Mushroom','Pork Humba','Chop Suey','Shanghai Rolls / Sotanghon Guisado','Vegetable Salad'],2),
('Regular','Menu D',array['Beef Broccoli','Pork Humba','Chop Suey','Shanghai Rolls / Sotanghon Guisado','Vegetable Salad'],3),
('Regular','Menu E',array['Beef Caldereta','Fried Chicken','Four Seasons','Shanghai Rolls / Sotanghon Guisado','Vegetable Salad'],4),
('Special','Menu A',array['Beef Mushroom','Chicken Cordon Bleu','Pork Humba','Chop Suey','Shanghai Rolls / Sotanghon Guisado','Vegetable Salad'],5),
('Special','Menu B',array['Beef Caldereta','Chicken Fillet','Mixed Seafood','Four Seasons','Shanghai Rolls / Pancit Canton','Vegetable Salad'],6),
('Special','Menu C',array['Beef Steak','Fish Fillet','Bicol Express','Chop Suey','Shanghai Rolls / Sotanghon Guisado','Vegetable Salad'],7),
('Special','Menu D',array['Beef Steak','Sweet & Sour Fish','Calamares','Chop Suey','Shanghai Rolls / Sotanghon Guisado','Vegetable Salad'],8);

create table public.catering_rates (id bigint generated always as identity primary key, type text, small int, medium int, large int);
alter table public.catering_rates enable row level security;
grant select on public.catering_rates to anon;
create policy "public read" on public.catering_rates for select to anon using (true);
insert into public.catering_rates (type,small,medium,large) values
('Regular',320,275,250),
('Special',385,350,325);

create table public.photos (id bigint generated always as identity primary key, section text, src text, alt text, caption text, sort int);
alter table public.photos enable row level security;
grant select on public.photos to anon;
create policy "public read" on public.photos for select to anon using (true);
insert into public.photos (section,src,alt,caption,sort) values
('gallery','images/food1.jpg','Chicken dish with sauce','',0),
('gallery','images/food2.jpg','Sweet and sour dish','',1),
('gallery','images/food3.jpg','Sliced chicken rolls','',2),
('gallery','images/food4.jpg','Fried spring rolls','',3),
('events','images/event-blue.jpg','Wedding reception hall with blue and white decor','Wedding setup in blue and white',4),
('events','images/event-green.jpg','Function hall with long tables, hanging leaves and yellow drapes','Garden theme in green and yellow',5),
('events','images/event-gold.jpg','Long banquet table with gold decor and chandeliers','Gold theme banquet',6),
('food','images/cordon-bleu.jpg','Tray of sliced chicken cordon bleu with sauce','Chicken cordon bleu',7),
('food','images/beef.jpg','Tray of sliced beef with mushrooms, onions and peppers','Beef with mushrooms',8),
('food','images/humba.jpg','Tray of pork humba topped with egg slices and onion rings','Pork humba',9),
('food','images/lumpia.jpg','Tray of Shanghai rolls with dipping sauce','Shanghai rolls',10),
('food','images/sotanghon.jpg','Tray of sotanghon guisado with shrimp and calamansi','Sotanghon guisado',11);

create table public.terms (id bigint generated always as identity primary key, body text, sort int);
alter table public.terms enable row level security;
grant select on public.terms to anon;
create policy "public read" on public.terms for select to anon using (true);
insert into public.terms (body,sort) values
('Book at least 10 days ahead.',0),
('The price includes the venue. A small fee applies to the sound system and projector.',1),
('A down payment of at least 50% is required upon booking or reservation.',2),
('Full payment is due before the event date.',3),
('Prices may change without prior notice.',4),
('Catering outside the venue may have extra charges, such as transport and service fees.',5);

create table public.contacts (id bigint generated always as identity primary key, label text, phone text, sort int);
alter table public.contacts enable row level security;
grant select on public.contacts to anon;
create policy "public read" on public.contacts for select to anon using (true);
insert into public.contacts (label,phone,sort) values
('Page','0935 096 1062',0),
('Globe','0945 215 9858',1),
('Smart','0947 206 8361',2);

