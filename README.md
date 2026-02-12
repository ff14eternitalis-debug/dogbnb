# DogBnB - The Dog Walking Platform (Rails Edition)

![Ruby](https://img.shields.io/badge/Ruby-3.4.2-red) ![Rails](https://img.shields.io/badge/Rails-8.0.2-red) ![Gems](https://img.shields.io/badge/Gems-Faker-blue)

Welcome to **DogBnB**, a database-centric project created as part of **The Hacking Project (THP)** bootcamp.
The goal of this project is to master ActiveRecord and complex database relationships (1-N and N-N) by building a functional backend for a platform where dogsitters can walk other people's dogs in exchange for cash-money.

## Prerequisites

- **Ruby** (version 3.4.2)
- **Rails** (version 8.0.2)
- **Gems**: `faker` (for generating seed data)

## Database Architecture

This project implements a relational schema to manage dogsitters, dogs, and their stroll interactions across various cities.

The schema is described below.

![DogBnB ERD](DogBnB-ERD.png)

### Entities and Attributes (ERD)

| Table       | Attributes                                           |
| ----------- | ---------------------------------------------------- |
| **CITY**    | `city_name` (string)                                 |
| **DOGSITTER** | `first_name`, `last_name` (string), `city_id` (FK)  |
| **DOG**     | `name`, `breed` (string), `city_id` (FK)             |
| **STROLL**  | `date` (datetime), `dogsitter_id`, `dog_id` (FK)     |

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

1. **Clone the repository**:

   ```bash
   git clone https://github.com/ff14eternitalis-debug/dogbnb.git
   cd dogbnb
   ```

2. **Install dependencies**:

   ```bash
   bundle install
   ```

3. **Setup the database**:

   ```bash
   rails db:create
   rails db:migrate
   ```

4. **Seed the database**:

   ```bash
   rails db:seed
   ```

   This will populate your database with 5 cities, 10 dogsitters, 10 dogs, and 15 strolls using the Faker gem.

## Usage & Testing

This is a backend-only project; verifications are done via the **Rails Console**.

```bash
rails console
```

### Useful commands to test associations

- Dogsitter's dogs (N-N through):

  ```ruby
  Dogsitter.first.dogs
  ```

- Dog's dogsitters (N-N through):

  ```ruby
  Dog.first.dogsitters
  ```

- City relationships (1-N):

  ```ruby
  City.first.dogsitters
  City.first.dogs
  ```

- Attributes through N-N:

  ```ruby
  Dogsitter.first.dogs.first.name
  Dog.first.dogsitters.first.last_name
  ```

## Key concepts

### 1. Advanced ActiveRecord associations

- **has_many :through**: Dogsitters and Dogs linked via Strolls (e.g. `dogsitter.dogs`).
- **Join table**: Stroll is the join table with its own attribute (`date`).

### 2. Database migrations

- Tables created in dependency order (cities before dogsitters/dogs, then strolls).
- Using `references` with `foreign_key: true` for foreign keys.

### 3. Data integrity & seeding

- `seeds.rb` creates records in valid order and uses Faker and `.sample`. Destroy order respects foreign keys.

## Related projects (THP BDD)

- [FreeDoc](https://github.com/ValVoy/THP---FreeDoc-Project) — Doctors, patients, appointments, specialties (N-N associations).
- [The Gossip Project](https://github.com/DevRedious/gossip-project) — Gossips, tags, comments, likes, private messages (polymorphic associations).

## Authors

This project is for educational use within The Hacking Project. Feel free to modify or improve it in your own fork.

Morgan, Romain & Valentin

_The Hacking Project 2026_
