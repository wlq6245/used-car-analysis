-- 二手车数据表
CREATE TABLE used_car (
    id INT PRIMARY KEY AUTO_INCREMENT,
    brand INT NOT NULL,
    car_age INT NOT NULL,
    gearbox TINYINT NOT NULL,
    kilometer INT NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

-- 无索引，全表扫描
EXPLAIN SELECT * FROM used_car WHERE brand = 5 AND car_age = 4;

-- 建立联合索引（最左前缀原则 brand + car_age）
CREATE INDEX idx_brand_carage ON used_car(brand, car_age);

-- 建立索引之后重新查看执行计划
EXPLAIN SELECT * FROM used_car WHERE brand = 5 AND car_age = 4;

-- 覆盖索引，减少回表
EXPLAIN SELECT brand, car_age, price FROM used_car WHERE brand = 5 AND car_age = 4;
