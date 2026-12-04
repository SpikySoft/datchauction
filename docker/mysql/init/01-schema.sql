USE dutchAuction;

CREATE TABLE users (
    username VARCHAR(50) NOT NULL PRIMARY KEY,
    password VARCHAR(500) NOT NULL,
    enabled TINYINT NOT NULL,
    email VARCHAR(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE authorities (
    username VARCHAR(50) NOT NULL,
    authority VARCHAR(50) NOT NULL,
    CONSTRAINT fk_authorities_users FOREIGN KEY (username) REFERENCES users (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE UNIQUE INDEX ix_auth_username ON authorities (username, authority);
CREATE FULLTEXT INDEX ft_authorities_username ON authorities (username);

CREATE TABLE auctions (
    ID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    description VARCHAR(2000) NULL,
    maxLots INT NULL,
    beginTime TIME NULL,
    maxDuration INT NULL,
    status VARCHAR(32) NULL,
    currentLots INT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE lots (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    lotName VARCHAR(255) NULL,
    startPrice DOUBLE NULL,
    minPrice DOUBLE NULL,
    status VARCHAR(32) NULL,
    auctionId INT NULL,
    FULLTEXT INDEX ft_lots_lotName (lotName)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE items (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NULL,
    description VARCHAR(2000) NULL,
    owner VARCHAR(50) NULL,
    lotID INT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE soldLots (
    lotId INT NOT NULL PRIMARY KEY,
    buyer VARCHAR(50) NULL,
    price DOUBLE NULL,
    seller VARCHAR(50) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE followedAuctions (
    username VARCHAR(50) NOT NULL,
    aucId INT NOT NULL,
    PRIMARY KEY (username, aucId)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO users (username, password, enabled, email) VALUES
    ('admin', '{noop}admin', 1, 'admin@localhost'),
    ('seller', '{noop}seller', 1, 'seller@localhost'),
    ('buyer', '{noop}buyer', 1, 'buyer@localhost');

INSERT INTO authorities (username, authority) VALUES
    ('admin', 'ROLE_ADMIN'),
    ('seller', 'ROLE_SELLER'),
    ('buyer', 'ROLE_BUYER');
