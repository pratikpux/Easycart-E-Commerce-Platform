-- Insert sample categories
INSERT INTO public.categories (id, name, description) VALUES
  ('550e8400-e29b-41d4-a716-446655440001', 'Electronics', 'Electronic devices and accessories'),
  ('550e8400-e29b-41d4-a716-446655440002', 'Clothing', 'Fashion and apparel'),
  ('550e8400-e29b-41d4-a716-446655440003', 'Books', 'Books and educational materials'),
  ('550e8400-e29b-41d4-a716-446655440004', 'Home & Garden', 'Home improvement and gardening supplies'),
  ('550e8400-e29b-41d4-a716-446655440005', 'Sports', 'Sports equipment and accessories')
ON CONFLICT (name) DO NOTHING;

-- Insert subcategories
INSERT INTO public.categories (id, name, description, parent_id) VALUES
  ('550e8400-e29b-41d4-a716-446655440011', 'Smartphones', 'Mobile phones and accessories', '550e8400-e29b-41d4-a716-446655440001'),
  ('550e8400-e29b-41d4-a716-446655440012', 'Laptops', 'Portable computers', '550e8400-e29b-41d4-a716-446655440001'),
  ('550e8400-e29b-41d4-a716-446655440013', 'Men''s Clothing', 'Clothing for men', '550e8400-e29b-41d4-a716-446655440002'),
  ('550e8400-e29b-41d4-a716-446655440014', 'Women''s Clothing', 'Clothing for women', '550e8400-e29b-41d4-a716-446655440002')
ON CONFLICT (name) DO NOTHING;
