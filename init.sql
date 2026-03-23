CREATE TABLE ingredients (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL, 
    current_stock DECIMAL(5, 3) DEFAULT 0.00,
    is_staple BOOLEAN DEFAULT false,
    volatility_score INT DEFAULT 1
);

CREATE TABLE recipes (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    prep_time INT DEFAULT 0,
    rating INT DEFAULT 5, 
    instructions JSONB
);

CREATE TABLE recipe_ingredients (
    recipe_id INT REFERENCES recipes(id) ON DELETE CASCADE,
    ingredient_id INT REFERENCES ingredients(id) ON DELETE CASCADE,
    amount_required DECIMAL(5,3) NOT NULL,
    PRIMARY KEY (recipe_id, ingredient_id) 
);
