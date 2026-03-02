	CREATE SCHEMA IF NOT EXISTS skillbox;
	SET search_path TO skillbox, public;
	
	CREATE TABLE managers (
		  manager_id SERIAL PRIMARY KEY,
		  manager_name VARCHAR(100) NOT NULL
		);
		
		CREATE TABLE users ( 
		  user_id SERIAL PRIMARY KEY,
		  username VARCHAR(50) NOT NULL UNIQUE,
		  manager_id INT,
		  
		CONSTRAINT fk_users_manager
			FOREIGN KEY (manager_id)
			REFERENCES managers(manager_id)
			ON DELETE SET NULL
		);
		
		CREATE TABLE groups (
		  group_id SERIAL PRIMARY KEY,
		  group_name VARCHAR(100) NOT NULL UNIQUE
		);
		
		CREATE TABLE user_group (
		  user_id INT NOT NULL,
		  group_id INT NOT NULL,
		
		  PRIMARY KEY (user_id, group_id),
		
		  CONSTRAINT fk_user
			FOREIGN KEY (user_id)
			REFERENCES users(user_id)
			ON DELETE CASCADE,
		
		  CONSTRAINT fk_group
			FOREIGN KEY (group_id)
			REFERENCES groups(group_id)
			ON DELETE CASCADE
		);
		
		CREATE TABLE tasks (
		  task_id SERIAL PRIMARY KEY,
		  task_name VARCHAR(200) NOT NULL,
		  author_id INT NOT NULL,
		  assigned_id INT,
		
		  CONSTRAINT fk_tasks_author
			FOREIGN KEY (author_id)
			REFERENCES users(user_id),
		
		  CONSTRAINT fk_tasks_assigned
			FOREIGN KEY (assigned_id)
			REFERENCES users(user_id)
		);
		
		CREATE INDEX IF NOT EXISTS idx_users_manager_id ON users(manager_id);
		
		CREATE INDEX IF NOT EXISTS idx_tasks_author_id ON tasks(author_id);
		CREATE INDEX IF NOT EXISTS idx_tasks_assigned_id ON tasks(assigned_id);
		
		CREATE INDEX IF NOT EXISTS idx_user_group_group_id ON user_group(group_id);