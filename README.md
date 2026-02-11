# DogBnB - The Dog Walking Platform (Rails Edition)

![Version](https://img.shields.io/badge/Ruby-3.4.2-red) ![Rails](https://img.shields.io/badge/Rails-8.0.2-red) ![Gems](https://img.shields.io/badge/Gems-Faker-blue)

Welcome to **DogBnB**, a database-centric project created as part of **The Hacking Project (THP)** bootcamp.
The goal of this project is to master ActiveRecord and complex database relationships (1-N and N-N) by building a functional backend for a platform where dogsitters can walk other people's dogs in exchange for cash-money.

## Prerequisites

- Ruby (version 3.4.2)
- Rails (version 8.0.2)
- Gems: `faker` (for generating seed data)

## Database Architecture

This project implements a relational schema to manage dogsitters, dogs, and their stroll interactions across various cities.

The project ERD schema is provided below (entity-relationship diagram).

![DogBnB ERD](Projet%20validant%2012_02_2026%20The%20Gossip%20Project.png)

### Entities and Attributes (ERD)

| Table      | Attributes                                        |
|------------|---------------------------------------------------|
| CITY       | city_name (string)                                |
| DOGSITTER  | first_name, last_name (string), city_id (FK)      |
| DOG        | name, breed (string), city_id (FK)                |
| STROLL     | date (datetime), dogsitter_id, dog_id (FK)        |

Rails automatically adds `id` (PK) and `created_at` / `updated_at` to each table.

### Relationships (ERD)

```
City (1) ----< (N) Dogsitter
City (1) ----< (N) Dog

Dogsitter (1) ----< (N) Stroll >---- (1) Dog

Dogsitter (N) >----< (N) Dog   (via Stroll)
```

### Model Relationships (code)

- **City**: A central hub. Dogsitters and Dogs all belong to a City.
- **Dogsitter & Dog**: Linked via a Many-to-Many relationship through Strolls.
- **Stroll**: The join table linking a Dogsitter to a Dog with a date attribute.

## Installation

1. Clone the repository:

    ```bash
    git clone <your-github-link>
    cd dogbnb
    ```

2. Install dependencies:

    ```bash
    bundle install
    ```

3. Setup the database:

    ```bash
    rails db:create
    rails db:migrate
    ```

4. Seed the database:

    ```bash
    rails db:seed
    ```

    This will populate your database with 5 cities, 10 dogsitters, 10 dogs, and 15 strolls using the Faker gem.

## Usage & Testing

Since this is a backend-only project, all verifications are performed via the **Rails Console**.

To enter the console, run:

```bash
rails console
```

### Useful Commands to Test Associations

- Check a Dogsitter's Dogs (N-N through):

    ```ruby
    Dogsitter.first.dogs
    ```

- Check a Dog's Dogsitters (N-N through):

    ```ruby
    Dog.first.dogsitters
    ```

- Verify City relationships (1-N):

    ```ruby
    City.first.dogsitters
    City.first.dogs
    ```

- Access attributes through N-N:

    ```ruby
    Dogsitter.first.dogs.first.name
    Dog.first.dogsitters.first.last_name
    ```

## Key Concepts Learned

### 1. Advanced ActiveRecord Associations

- **has_many :through**: Used to link Dogsitters and Dogs via Strolls. This allows for direct queries like `dogsitter.dogs` instead of manually searching through strolls.
- **Join Tables**: The Stroll model acts as a join table with its own attribute (`date`), making it more than a simple join.

### 2. Database Migrations

- Mastering the generation of tables with proper ordering (creating Cities before Dogsitters/Dogs).
- Using `references` to create foreign key constraints automatically.

### 3. Data Integrity & Seeding

- Writing a robust `seeds.rb` script that respects the order of creation (creating Cities before Dogsitters) and uses `.sample` to create realistic, randomized data links.

## Authors

This project is for educational use within The Hacking Project. Feel free to modify or improve it in your own fork.

Morgan, Romain & Valentin

**The Hacking Project 2026**
