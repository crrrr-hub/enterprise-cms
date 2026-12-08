

"""
db=MysqlDB()   artile_list=db.find_all("select * from article")

db.close()



with MysqlDB()  as DB:
    DB.find_all("select * from article")

"""

import pymysql


class MysqlDB:

    def __init__(self,
                 host='127.0.0.1',
                 user='root',
                 port=3306,
                 password='123456',
                 database='yunqi',
                 cursorclass=pymysql.cursors.DictCursor):
        print('数据库连接成功__init__')
        self.connection = pymysql.connect(host=host,
                                          user=user,
                                          port=port,
                                          password=password,
                                          database=database,
                                          cursorclass=cursorclass)

    # 定义查询全部的方法
    def find_all(self, sql, args=None):
        with self.connection.cursor() as cursor:
            cursor.execute(sql, args)
            result = cursor.fetchall()
            return result

    # 定义查询一条的方法
    def find_one(self, sql, args=None):
        with self.connection.cursor() as cursor:
            cursor.execute(sql, args)
            result = cursor.fetchone()
            return result
    # 定义插入的方法（args 用于参数化查询，可传元组）

    def insert(self, sql, args=None):
        with self.connection.cursor() as cursor:
            cursor.execute(sql, args)
            self.connection.commit()
            return cursor.lastrowid  # 返回增加成功数据的id
    # 定义删除的方法

    def delete(self, sql, args=None):
        with self.connection.cursor() as cursor:
            affected_rows = cursor.execute(sql, args)
            self.connection.commit()
            return affected_rows

    def update(self, sql, args=None):
        with self.connection.cursor() as cursor:
            affected_rows = cursor.execute(sql, args)
            self.connection.commit()
            return affected_rows

    def close(self):
        self.connection.close()

    # 定义上下文管理器
    def __enter__(self):
        print('__enter__')
        return self

    def __exit__(self, exc_type, exc_val, exc_tb):
       # 判断是否错误
        if exc_type:
            self.connection.rollback()  # 回滚
        print('__exit__')
        self.close()
