SET search_path TO moviereview;

INSERT INTO users (username, password_hash, role)
VALUES
    ('admin', '$2a$12$fVFRXcc/RTXZ1u.AmZ/59e2YEb.rhiD7hz81vv4DMEJiMViR5OfFq', 'ADMIN'),
    ('user', '$2a$12$oYtqR3XZajHKgNX6kT/ntuJd52wmQPxYSyFnLENJ9d4SIEm9Kqgri', 'USER'),
    ('alex', '$2b$12$examplehash3', 'USER'),
-- Non-hash password: dvwo&%FF9b5n
('Nexus541', '$2b$12$pIGi7dEEv6/qCaYUFqUSmeDGUcIn727qhCmyd9MllMW9XzMXOEz22', 'USER'),
-- Non-hash password: E%DbG*WjyaBA
('Mike_Hernandez', '$2b$12$uNV8/6pSHfys7Rs/YYMzkOMOYuIs/WYf9qor5oobFr08ZcsioF3BS', 'USER'),
-- Non-hash password: fiEm^ICCWnEo
('Drew_Wilson', '$2b$12$3xoYQRxrvLQ/QLhBGGOj5.awRFVBYNETyar5lsy1/JONopF.LLQYS', 'USER'),
-- Non-hash password: FhS6LGSdyqiN
('richardtho87', '$2b$12$b2vGzdZ5/uacT9CQKTa/1OSnbSZhZh0zjY/6cejvxSbqxyn39emIO', 'USER'),
-- Non-hash password: *YLK8dbWhQ%U
('sys64', '$2b$12$.3.601zFBcNYrBNx3rNlbOhcf54ak9IMIwGIp2uwCY2unbT8o2l6q', 'USER'),
-- Non-hash password: QOhtUG$cdcv8
('admin571', '$2b$12$BHM0iRUqqIMjhPF5pUL90u6XTEcTLkDSKfcusSBixldQIFV85b2ua', 'USER'),
-- Non-hash password: zjHcaOlAmP38
('Lisa_Perez', '$2b$12$PW2hv9Kw3blfPz0oz3qAl.CHEHnzTITALl15yDMg/VJD7B88PNO.q', 'USER'),
-- Non-hash password: 5Mr41WB2PT#4
('code_hacker', '$2b$12$mOoju0KuFvSvncA07P2hu.fqTrcNGHPpV.JtYDc3kflzguP1FZDC6', 'USER'),
-- Non-hash password: #YM#9RYyrR!8
('script_master', '$2b$12$zx9sKgjxxouVAwr4R1717ezkyJxmsYS3tj5cXAfyVd0dVa5vtxzjG', 'USER'),
-- Non-hash password: K5NL*1R6bIt&
('digital_talker', '$2b$12$Bn85IrSnQXge.Esm59sGPeHmbCH2omrL0ccpuH1wtfrQDmZD4/8ru', 'USER'),
-- Non-hash password: fL8WPYKT@ZVy
('Blake_Robinson', '$2b$12$367l3UVWOOM6XMHugk37UesIVYdgq3.YAhrXt7Z.R1NsqRmk.e7g.', 'USER'),
-- Non-hash password: 1hhw%#aSvihr
('bin_talker', '$2b$12$6l7JOTsWVj2/wqF5hqjLnueIQSBTwWZ2WfH6H5ZlzUJnurppNyCbS', 'USER'),
-- Non-hash password: gg!Tt!&7z6K4
('tech219', '$2b$12$bTaSfe3Ni0ypxvwIe4SIgOHVgpXgDmRgVviSVhM9m4/xcI3zGmV7K', 'USER'),
-- Non-hash password: wWRmpH%Kn!kR
('net_master', '$2b$12$cKDQVKFrXrltiIKCs3o5r.2zrlrDtJk3MYAq6J0uBUGxo1ksD2OL.', 'USER'),
-- Non-hash password: $IzceLac!Rf#
('sarahyou92', '$2b$12$44/DSKRzeMeiNXpqxdiAMeo0QWuPiyCOFjKpLFsDpis5T.lAm00P6', 'USER'),
-- Non-hash password: 1H!zyPAa74Hm
('code833', '$2b$12$KsrfmxTcWirJo98xxTwDj.A1aQqvZFSnMaKAykAG/O7CbGNCPnmp2', 'USER'),
-- Non-hash password: @az1Ejd6ngfU
('Phoenix845', '$2b$12$4BX5s6Jqd/vDRySDmbWZC.nAzPuqeY7AF7XmGpQPbF7kjPrehFgsi', 'USER'),
-- Non-hash password: OMKLle&D2lWV
('christophermar4', '$2b$12$Dk4Hy.Ki/jgswgmfd27g0.NxU7VuHiGdFAdBa3KuHCr96KX1yFRIe', 'USER'),
-- Non-hash password: !owt#3xyz2Z4
('danieltho52', '$2b$12$K9BHpDIIJAJd3WcXsKMPo.bth4VwuzQk7Uxdum4gPolYa84xiNaEO', 'USER'),
-- Non-hash password: *C3KS#x1QG9F
('git438', '$2b$12$xHzk5APfJDAvQdnW1LSch.u2IJTSV6.vJy9AWuIMU06pAtlPdjdH6', 'USER'),
-- Non-hash password: iBT*YkYq4%*U
('Force452', '$2b$12$cVi16DyAOpnNc8H7A1OfkOk7O4kZiarbccYGhuiTu6YBzHggLeLSe', 'USER'),
-- Non-hash password: ROyMNwaH4vu*
('danielwhi31', '$2b$12$nRBveXXFWcm8Vj11kib0h.gU8NEJm5pDfVtX09jhhyB0.CbCX9hAC', 'USER'),
-- Non-hash password: GaVrmSIqmULm
('taylorbro50', '$2b$12$iMPMO1iSsG/ezP0wHlhtNeb02HsNs4KlozUPgrxuRLpP7Hi3GzRMu', 'USER'),
-- Non-hash password: yzQeyqRL2%*S
('Thunder627', '$2b$12$zPA9HRJU2TwXUm8Q6f6nmei3TJKQq41lqW7x35sM4ssqonN17aMaO', 'USER'),
-- Non-hash password: N2GULYyrxwjT
('Ninja411', '$2b$12$OrhRXy2JRbc6JMidt.fcoeLTR.IJA.GazSa9vohqzXdQ6P/nKxeiS', 'USER'),
-- Non-hash password: r3L6q&yjY*Iu
('bin_ninja', '$2b$12$yY.YThgWMs6JKpstGQT/Xu/v/zFgoxGj0l9aQ3FKnqLJuiZN58glK', 'USER'),
-- Non-hash password: 6ef8JXBsj78H
('Thunder489', '$2b$12$qtikeg7DQcY2gkr7K8bU0.hzzVkZL9bN8SMzqyPTO3Ka4hGkUE28m', 'USER'),
-- Non-hash password: bolq@LCyF@9@
('jamiewhi23', '$2b$12$sV4a./AU1ZVZTmEdsT8zvuj00kNs2quLZombNX3o6CAZarfL/G0gi', 'USER'),
-- Non-hash password: 3wv#DuWegvVI
('jessicasan24', '$2b$12$KvGsaGwMwsizkn2sdvL8T.0gUqnlPKb11.Nydn8qrA2aReLQAkR1q', 'USER'),
-- Non-hash password: L&TQtSGKBF@5
('jordanher95', '$2b$12$2UusZcCwvE2pPkhNSdgzKuEj/C0uAuPyI7GqtIqdNiislpgR1dLb6', 'USER'),
-- Non-hash password: 2fgS6E!xxq08
('app_guru', '$2b$12$chjxJMrW0eFOr0SktcAUgu3yLZfBJjQCT.u4QP0Zq9pMLO8dPIXZy', 'USER'),
-- Non-hash password: OvW&sYg*7bPb
('security_guru', '$2b$12$rp2lhz3ZhkiPNz5P7gEQ7u8abyLoGZMd3JNfvU1A0RN.sI5RkC7hC', 'USER'),
-- Non-hash password: M8G$M@^VgLZS
('Vortex721', '$2b$12$kNMfH0gxWv3V0PzLTZa7ZOoHt7L4jP7xJTmPZ6FQ2d8GuF5q0hZt6', 'USER'),
-- Non-hash password: g3PqD&aPRlCZ
('app_master', '$2b$12$RpMJlDH6kIlpOEJWQBmqk.0ZL8qVnfHvQ9l8sHfWFnKQnR1lELzjG', 'USER'),
-- Non-hash password: f%jVvuW2HQb7
('williamand60', '$2b$12$Hkq2n5nDHHJLZaKDPbPTy.YhW8p6i0KMvQnYrqB8qrLhNUl.5QZ4u', 'USER'),
-- Non-hash password: *^dXjJL#oOWe
('sys_admin', '$2b$12$dNmCJ0F8DPpViQXMUyQxjeVqKK2m42sJPKvUNzFOjKqEQMNT2cMH2', 'USER'),
-- Non-hash password: 5qFz&dLM@YeU
('sys316', '$2b$12$Eqc7w2sGLy5h5B6p1aXzXeZU9LN8mfvQgKCqVnOqL7T2RslvI2gXu', 'USER'),
-- Non-hash password: W!aMpLYsVmJm
('app_talker', '$2b$12$5G6w7c1ZL2jFRjKJLDrG.u3fGxE6HvAp0d8q1sFXumlJ8NhDvE3jC', 'USER'),
-- Non-hash password: LLhqe8LN*^%d
('MysteryX47', '$2b$12$Vy9zPdLWmHXPSrMx5f8sFOsVEZQKjR1Jk3qLvMhN7nY2sO4P8X1kW', 'USER'),
-- Non-hash password: !5bEeqP%68eL
('api_hacker', '$2b$12$bDfXXQ8j9h7CKz5R4zPQCuTvL1Ek3pI9vDjM0sN5oL6qW0sAu2Bx2', 'USER'),
-- Non-hash password: d8M@Q9jWvRvB
('Daniel_Jackson', '$2b$12$6R2vV7aH3Jb4KmLn1YpQpuA5z8XcD0EfG1HqI2jK3lMnOp4rQq5tS', 'USER'),
-- Non-hash password: i5j&eN#F1WP4
('sys_hacker', '$2b$12$LqRxNVjKwP2ZsAyBqC0D0eDfG1hI2jK3lM4nO5pQ6rS7tU8vW9xYza', 'USER'),
-- Non-hash password: OHGpYV6kxQu2
('app_boss', '$2b$12$YzAbCdEfGhIjKlMnOpQrStUvWxYzAbCdEfGhIjKlMnOpQrStUvWxYz', 'USER'),
-- Non-hash password: zIFsnnKcF
('api484', '$2b$12$5yBtl1zjtWsCZkda8CBxUOmOMt7bdYRqycUylp3pfqKZV9lzRk5wO', 'USER'),
-- Non-hash password: zyl$4jpWnHaO
('data_hacker', '$2b$12$pCokPZF/NQHfwU54i7d0yuCw8QEBOdezMDXFQDCYuHTpSQyzy2bE2', 'USER'),
-- Non-hash password: 9b$RKU72yg#u
('nancytho2', '$2b$12$H607t8lbULyTiQVmk2cdgOtGTW.NJelKdEsZF4Z6vXPg8eT53aMaK', 'USER'),
-- Non-hash password: myfy8t^EDL*A
('sys_editor', '$2b$12$7KvyLHLMjq54BWX46HhHyu5KrPrYhez4i8adgkJlo/BDZ7PcI5Pu6', 'USER'),
-- Non-hash password: CIahwpR0pwfs
('Storm328', '$2b$12$ia7NSXYzaEaPAzkfWtNrXu0sL30WrwhtgCtLHyPxWFGsmvRhdivMy', 'USER'),
-- Non-hash password: ^&BKy1nYDpv@
('Alex_Jackson', '$2b$12$nv9EiJHKh1sKCRb./Lr9oeDonDQyg51iLrBfRcLTcN.3mlzEFGKgi', 'USER'),
-- Non-hash password: qPFuqPFjbrzL
('jamesmoo29', '$2b$12$PzXQ3hI1aEYyTX4wtFKHE.yL30haLift0COSvEqy6gJ4ig8OBbaCm', 'USER'),
-- Non-hash password: eL704xUqQ3AV
('sys_chief', '$2b$12$JC8MVEoBqjbHA1kvK5R.VO50kxBwMddVbyd79/IbgOji/JLHMJLM2', 'USER'),
-- Non-hash password: 0GpoXDpjiF9c
('sys4', '$2b$12$x9EOQT5MsS38E81AWw2Tm.K1ZwovcMtB1PoyUga.WnyA/Es/YJLpK', 'USER'),
-- Non-hash password: WXYO^fp$67dN
('data346', '$2b$12$N279khKlc4KLww8J5Jtwb.e7cKamQsceM4oPBrQj7b53oGlBk8dIW', 'USER'),
-- Non-hash password: S^QTU3@&K3oc
('net_hacker', '$2b$12$2c19URNZC.0FSoN3eTpMvueTD09UPWIUXcGqFfd1toGHES8jCERgK', 'USER'),
-- Non-hash password: gonojd^#p4!C
('cyber_talker', '$2b$12$hYCtaibB9hg1Mxk2bU/E0uP3lvA9OdDuSZQ6pnoh/icR6YrcisInO', 'USER'),
-- Non-hash password: &ccYLbxkWvjK
('Sarah_Lopez', '$2b$12$3oS2KY3HcZU3RXNzqddFhu3U0Cb16T0bsdsGAFjqSNkenvRZ5kWdu', 'USER'),
-- Non-hash password: 3*Vhi*z0g8dG
('christopherdav39', '$2b$12$23NgdIe2x94IPcpI06TAt.94/wYdx8o4JbuIo8TLM0MGY9HK5MWsS', 'USER'),
-- Non-hash password: OX*pyqU^DPNG
('digital0', '$2b$12$ypM3.jiUQfwJt4n6PizMnON/uBVohznTzvh1wpg9f9XHxAuR4jbDe', 'USER'),
-- Non-hash password: 4gX2vQ@!dXlK
('Sarah_Young', '$2b$12$dQhPLs2JobnlbWtj/oHdUeATMNRze/ki1xtWx/HOPm77y7OfiVg6C', 'USER'),
-- Non-hash password: exW%1u$F19p
('Viper985', '$2b$12$OjQI6L9/7oZxxdh/aXPylOMCLKfZ6oA/j51hP9AedO75/uQ1PATSG', 'USER'),
-- Non-hash password: Qg5m2xbSS#YG
('root823', '$2b$12$o6KHMEn6SMg.XqaBlTiXj.tCbSvLyNsWLqidRPabsJv/SrNEcunZW', 'USER'),
-- Non-hash password: KqZUyZkoFAOu
('net457', '$2b$12$qDXumw3HD0CHsds4ChLj7.530ZYY4BA7fJcom6ieqr9t2HNPFFt/W', 'USER'),
-- Non-hash password: 818Kq&Z2A8b*
('app94', '$2b$12$N9Xs8nnGUwW4lll9AIz1su7NPyn8yaB69LQx70BZF82wJ1uXqRzVy', 'USER'),
-- Non-hash password: 7^cKaSw1MW^^
('jamesand39', '$2b$12$yB.vZCmE8PGsn9Mq/LHbR.JGrSDFVYV3hC3SBgV.BtiomDGqXEtjK', 'USER'),
-- Non-hash password: 2&wjjDv*&M1P
('Dragon915', '$2b$12$U6vH5QiUb2NYwfGQDmvyh.D.Rl./xiccHhj5l1ebHWySnR2FC1nj2', 'USER'),
-- Non-hash password: nOEp8ajLDGdN
('nettech79', '$2b$12$H5hW7K2nNl6VxQpOr.pQpOjA0cN1dK3eL4fM5gN6oP7qR8sT9uV0w', 'USER'),
-- Non-hash password: l1W%KrGtM^A@
('Shadow844', '$2b$12$Z9yX8vW7uT6sR5qP8oN7mL6kJ5iH4gF3eD2cB1aZ0yX9wV8uT7sR6', 'USER'),
-- Non-hash password: N@BqR9fXkuP3
('app_hacker', '$2b$12$O5nM4lK3jI2hG1fE0dC9bA8zY7xW6vU5tS4rQ3pO2nM1lK0jI9hG', 'USER'),
-- Non-hash password: !^gZvSsRpQoM
('security0', '$2b$12$H8vG7fE6dC5bA4zY3xW2vU1tS0rQ9pO8nM7lK6jI5hG4fE3dC2bA', 'USER'),
-- Non-hash password: 7YxWvU#tSrQp
('Echo768', '$2b$12$O7nM6lK5jI4hG3fE2dC1bA0zY9xW8vU7tS6rQ5pO4nM3lK2jI1hG0', 'USER'),
-- Non-hash password: *KmJiHgFeDcB
('creator_dev', '$2b$12$Z8yX7wV6uT5sR4qP3oN2mL1kJ0iH9gF8eD7cB6aZ9yX8wV7uT6sR', 'USER'),
-- Non-hash password: soPnOmLkJiHg
('Blaze639', '$2b$12$C9bA0zY8xW7vU6tS5rQ4pO3nM2lK1jI0hG9fE8dC7bA6zY5xW4vU', 'USER'),
-- Non-hash password: FeDcBaZ^YxWv
('Creator456', '$2b$12$T0sR9qP8oN7mL6kJ5iH4gF3eD2cB1aZ0yX9wV8uT7sR6qP5oN4m', 'USER'),
-- Non-hash password: LkJiHgFeDcBa
('sys_defender', '$2b$12$Z1yX0wV9uT8sR7qP6oN5mL4kJ3iH2gF1eD0cB9aZ8yX7wV6uT5s', 'USER'),
-- Non-hash password: RpQoNmLkJiHg
('RoyalKing88', '$2b$12$R2qP1oN0mL9kJ8iH7gF6eD5cB4aZ3yX2wV1uT0sR9qP8oN7mL6k', 'USER'),
-- Non-hash password: FeDcBaZ^YxWv
('config_guru', '$2b$12$J3iH2gF1eD0cB9aZ8yX7wV6uT5sR4qP3oN2mL1kJ0iH9gF8eD7c', 'USER'),
-- Non-hash password: B6aZ5yX4wV3uT
('Nexus919', '$2b$12$Z4yX3wV2uT1sR0qP9oN8mL7kJ6iH5gF4eD3cB2aZ1yX0wV9uT8s', 'USER'),
-- Non-hash password: R7qP6oN5mL4kJ
('app_security', '$2b$12$R5qP4oN3mL2kJ1iH0gF9eD8cB7aZ6yX5wV4uT3sR2qP1oN0mL9k', 'USER'),
-- Non-hash password: JiHgFeDcBaZ^
('Ryan_Smith', '$2b$12$K6jI5hG4fE3dC2bA1zY0xW9vU8tS7rQ6pO5nM4lK3jI2hG1fE0d', 'USER'),
-- Non-hash password: CBaZ9yX8wV7uT
('server_admin', '$2b$12$C7bA6zY5xW4vU3tS2rQ1pO0nM9lK8jI7hG6fE5dC4bA3zY2xW1', 'USER'),
-- Non-hash password: vU6tS5rQ4pO3n
('gamemaster123', '$2b$12$M8lK7jI6hG5fE4dC3bA2zY1xW0vU9tS8rQ7pO6nM5lK4jI3hG2', 'USER'),
-- Non-hash password: FeDcBaZ^YxWv
('Cipher501', '$2b$12$Z9yX8wV7uT6sR5qP4oN3mL2kJ1iH0gF9eD8cB7aZ6yX5wV4uT3s', 'USER'),
-- Non-hash password: R2qP1oN0mL9kJ
('sys_wizard', '$2b$12$R0qP9oN8mL7kJ6iH5gF4eD3cB2aZ1yX0wV9uT8sR7qP6oN5mL4k', 'USER'),
-- Non-hash password: 8iH7gF6eD5cB4
('dev_master', '$2b$12$J1iH0gF9eD8cB7aZ6yX5wV4uT3sR2qP1oN0mL9kJ8iH7gF6eD5c', 'USER'),
-- Non-hash password: B2aZ1yX0wV9uT
('Phoenix203', '$2b$12$Z2yX1wV0uT9sR8qP7oN6mL5kJ4iH3gF2eD1cB0aZ9yX8wV7uT6s', 'USER'),
-- Non-hash password: R9qP8oN7mL6kJ
('code_master', '$2b$12$R3qP2oN1mL0kJ9iH8gF7eD6cB5aZ4yX3wV2uT1sR0qP9oN8mL7k', 'USER'),
-- Non-hash password: JiHgFeDcBaZ^
('python_dev', '$2b$12$K4jI3hG2fE1dC0bA9zY8xW7vU6tS5rQ4pO3nM2lK1jI0hG9fE8d', 'USER'),
-- Non-hash password: CBaZ7yX6wV5uT
('MysticForce99', '$2b$12$C5bA4zY3xW2vU1tS0rQ9pO8nM7lK6jI5hG4fE3dC2bA1zY0xW', 'USER'),
-- Non-hash password: 9vU8tS7rQ6pO5
('admin_boss', '$2b$12$M6lK5jI4hG3fE2dC1bA0zY9xW8vU7tS6rQ5pO4nM3lK2jI1hG0f', 'USER'),
-- Non-hash password: EDcBaZ^YxWvU
('tech_master', '$2b$12$Z7yX6wV5uT4sR3qP2oN1mL0kJ9iH8gF7eD6cB5aZ4yX3wV2uT1s', 'USER'),
-- Non-hash password: R0qP9oN8mL7kJ
('digital_master', '$2b$12$R4qP3oN2mL1kJ0iH9gF8eD7cB6aZ5yX4wV3uT2sR1qP0oN9mL8', 'USER'),
-- Non-hash password: K5jI4hG3fE2dC
('ultimateadmin', '$2b$12$J5iH4gF3eD2cB1aZ0yX9wV8uT7sR6qP5oN4nM3lK2jI1hG0fE9', 'USER');

INSERT INTO movies (
    title,
    release_year,
    description,
    poster_url,
    trailer_url,
    duration_minutes
)
VALUES
    (
        'Inception',
        2010,
        'A thief who steals corporate secrets through dream-sharing technology is given the task of planting an idea.',
        'https://example.com/posters/inception.jpg',
        'https://example.com/trailers/inception.mp4',
        148
    ),
    (
        'The Dark Knight',
        2008,
        'Batman faces a criminal mastermind known as the Joker.',
        'https://example.com/posters/dark-knight.jpg',
        'https://example.com/trailers/dark-knight.mp4',
        152
    ),
    (
        'Interstellar',
        2014,
        'A team of explorers travels through a wormhole in space in search of a new home for humanity.',
        'https://example.com/posters/interstellar.jpg',
        'https://example.com/trailers/interstellar.mp4',
        169
    ),
    (
        'The Matrix',
        1999,
        'A hacker discovers that reality is a simulated world.',
        'https://example.com/posters/matrix.jpg',
        'https://example.com/trailers/matrix.mp4',
        136
    ),
    (
        'Pulp Fiction',
        1994,
        'Several interconnected stories unfold around criminals and a mysterious briefcase.',
        'https://example.com/posters/pulp-fiction.jpg',
        'https://example.com/trailers/pulp-fiction.mp4',
        154
    );

INSERT INTO actors (name, image_url)
VALUES
    ('Leonardo DiCaprio', 'https://example.com/actors/leonardo-dicaprio.jpg'),
    ('Joseph Gordon-Levitt', 'https://example.com/actors/joseph-gordon-levitt.jpg'),
    ('Christian Bale', 'https://example.com/actors/christian-bale.jpg'),
    ('Heath Ledger', 'https://example.com/actors/heath-ledger.jpg'),
    ('Matthew McConaughey', 'https://example.com/actors/matthew-mcconaughey.jpg'),
    ('Keanu Reeves', 'https://example.com/actors/keanu-reeves.jpg'),
    ('Laurence Fishburne', 'https://example.com/actors/laurence-fishburne.jpg'),
    ('John Travolta', 'https://example.com/actors/john-travolta.jpg'),
    ('Samuel L. Jackson', 'https://example.com/actors/samuel-l-jackson.jpg');

INSERT INTO creators (name, image_url)
VALUES
    ('Christopher Nolan', 'https://example.com/creators/christopher-nolan.jpg'),
    ('Lana Wachowski', 'https://example.com/creators/lana-wachowski.jpg'),
    ('Lilly Wachowski', 'https://example.com/creators/lilly-wachowski.jpg'),
    ('Quentin Tarantino', 'https://example.com/creators/quentin-tarantino.jpg');

INSERT INTO genres (name)
VALUES
    ('Action'),
    ('Adventure'),
    ('Drama'),
    ('Science Fiction'),
    ('Thriller'),
    ('Crime');

INSERT INTO movie_actors (movie_id, actor_id)
VALUES
    (1, 1),
    (1, 2),
    (2, 3),
    (2, 4),
    (3, 5),
    (4, 6),
    (4, 7),
    (5, 8),
    (5, 9);

INSERT INTO movie_creators (movie_id, creator_id)
VALUES
    (1, 1),
    (2, 1),
    (3, 1),
    (4, 2),
    (4, 3),
    (5, 4);

INSERT INTO movie_genres (movie_id, genre_id)
VALUES
    (1, 1),
    (1, 4),
    (1, 5),
    (2, 1),
    (2, 3),
    (2, 5),
    (2, 6),
    (3, 2),
    (3, 3),
    (3, 4),
    (4, 1),
    (4, 4),
    (4, 5),
    (5, 3),
    (5, 5),
    (5, 6);

INSERT INTO reviews (user_id, movie_id, rating, text)
VALUES
    (1, 1, 9, 'Amazing visuals and a fantastic story.'),
    (1, 2, 10, 'Excellent movie with an incredible performance by Heath Ledger.'),
    (1, 3, 9, 'Great combination of science fiction and emotional storytelling.'),
    (1, 4, 9, 'A classic that still holds up.'),
    (1, 5, 8, 'Great characters and memorable dialogue.'),
    (2, 1, 8, 'Very creative and visually impressive.'),
    (2, 3, 10, 'One of my favorite science fiction movies.'),
    (3, 2, 9, 'Great action and performances.');

INSERT INTO watchlists (user_id, name)
VALUES
    (1, 'Watch Soon'),
    (1, 'Favorites'),
    (1, 'Weekend Movies'),
    (2, 'My Favorites'),
    (2, 'To Watch'),
    (3, 'Movies for Later');

INSERT INTO movie_watchlists (watchlist_id, movie_id, added_at)
VALUES
    (1, 3, CURRENT_TIMESTAMP),
    (1, 4, CURRENT_TIMESTAMP),
    (1, 5, CURRENT_TIMESTAMP),
    (2, 1, CURRENT_TIMESTAMP),
    (2, 2, CURRENT_TIMESTAMP),
    (2, 3, CURRENT_TIMESTAMP),
    (3, 2, CURRENT_TIMESTAMP),
    (3, 5, CURRENT_TIMESTAMP),
    (4, 1, CURRENT_TIMESTAMP),
    (4, 2, CURRENT_TIMESTAMP),
    (5, 3, CURRENT_TIMESTAMP),
    (5, 4, CURRENT_TIMESTAMP),
    (6, 1, CURRENT_TIMESTAMP),
    (6, 4, CURRENT_TIMESTAMP);

INSERT INTO subscription_plans (
    name,
    price,
    duration_days
)
VALUES
    ('Free', 0.00, 30),
    ('Monthly', 9.99, 30),
    ('Yearly', 99.99, 365);

INSERT INTO user_subscriptions (
    user_id,
    plan_id,
    started_at,
    expires_at,
    status
)
VALUES
    (
        1,
        2,
        CURRENT_TIMESTAMP,
        CURRENT_TIMESTAMP + INTERVAL '30 days',
     'ACTIVE'
    ),
    (
        2,
        3,
        CURRENT_TIMESTAMP,
        CURRENT_TIMESTAMP + INTERVAL '365 days',
        'EXPIRED'
    ),
    (
        3,
        1,
        CURRENT_TIMESTAMP,
        CURRENT_TIMESTAMP + INTERVAL '30 days',
     'CANCELLED'
    );
