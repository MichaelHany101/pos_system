import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/cart_item.dart';
import '../models/category.dart';
import '../models/employee_account.dart';
import '../models/product.dart';
import '../models/return_record.dart';
import '../models/sale.dart';
import '../models/sale_item.dart';

class AppDatabase {
  AppDatabase._();

  static final AppDatabase instance = AppDatabase._();
  static const _databaseName = 'flutter_pos.db';
  static const _databaseVersion = 3;

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    final path = join(await getDatabasesPath(), _databaseName);
    _database = await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
    return _database!;
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE categories(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL UNIQUE
      )
    ''');

    await db.execute('''
      CREATE TABLE products(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        barcode TEXT NOT NULL UNIQUE,
        cost REAL NOT NULL,
        price REAL NOT NULL,
        stock INTEGER NOT NULL,
        category TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE sales(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        created_at TEXT NOT NULL,
        subtotal REAL NOT NULL,
        tax REAL NOT NULL,
        total REAL NOT NULL,
        profit REAL NOT NULL,
        payment_method TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE sale_items(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        sale_id INTEGER NOT NULL,
        product_id INTEGER NOT NULL,
        product_name TEXT NOT NULL,
        quantity INTEGER NOT NULL,
        unit_price REAL NOT NULL,
        unit_cost REAL NOT NULL,
        returned_quantity INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY(sale_id) REFERENCES sales(id),
        FOREIGN KEY(product_id) REFERENCES products(id)
      )
    ''');

    await _createReturnsTable(db);
    await _createEmployeesTable(db);
    await _seedProducts(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await _addColumnIfMissing(
        db,
        'products',
        'cost',
        'REAL NOT NULL DEFAULT 0',
      );
      await _addColumnIfMissing(
        db,
        'sales',
        'subtotal',
        'REAL NOT NULL DEFAULT 0',
      );
      await _addColumnIfMissing(db, 'sales', 'tax', 'REAL NOT NULL DEFAULT 0');
      await _addColumnIfMissing(
        db,
        'sales',
        'profit',
        'REAL NOT NULL DEFAULT 0',
      );
      await _addColumnIfMissing(
        db,
        'sale_items',
        'unit_cost',
        'REAL NOT NULL DEFAULT 0',
      );
      await _addColumnIfMissing(
        db,
        'sale_items',
        'returned_quantity',
        'INTEGER NOT NULL DEFAULT 0',
      );
      await _createReturnsTable(db);
      await db.execute(
        'UPDATE sales SET subtotal = total, tax = 0 WHERE subtotal = 0',
      );
    }
    if (oldVersion < 3) {
      await db.execute('''
        CREATE TABLE IF NOT EXISTS categories(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL UNIQUE
        )
      ''');
      await _createEmployeesTable(db);
      final rows = await db.rawQuery('SELECT DISTINCT category FROM products');
      for (final row in rows) {
        final name = row['category'] as String?;
        if (name != null && name.trim().isNotEmpty) {
          await db.insert('categories', {
            'name': name.trim(),
          }, conflictAlgorithm: ConflictAlgorithm.ignore);
        }
      }
    }
  }

  Future<void> _createReturnsTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS returns(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        sale_id INTEGER NOT NULL,
        sale_item_id INTEGER NOT NULL,
        product_id INTEGER NOT NULL,
        product_name TEXT NOT NULL,
        quantity INTEGER NOT NULL,
        refund_amount REAL NOT NULL,
        created_at TEXT NOT NULL,
        reason TEXT NOT NULL,
        FOREIGN KEY(sale_id) REFERENCES sales(id),
        FOREIGN KEY(sale_item_id) REFERENCES sale_items(id),
        FOREIGN KEY(product_id) REFERENCES products(id)
      )
    ''');
  }

  Future<void> _createEmployeesTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS employees(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL
      )
    ''');
  }

  Future<void> _addColumnIfMissing(
    Database db,
    String table,
    String column,
    String definition,
  ) async {
    final info = await db.rawQuery('PRAGMA table_info($table)');
    final exists = info.any((row) => row['name'] == column);
    if (!exists) {
      await db.execute('ALTER TABLE $table ADD COLUMN $column $definition');
    }
  }

  Future<void> _seedProducts(Database db) async {
    const products = [
      Product(
        name: 'Espresso',
        barcode: 'COF-ESP',
        cost: 1.10,
        price: 2.75,
        stock: 80,
        category: 'Coffee',
      ),
      Product(
        name: 'Latte',
        barcode: 'COF-LAT',
        cost: 1.75,
        price: 4.25,
        stock: 65,
        category: 'Coffee',
      ),
      Product(
        name: 'Iced Tea',
        barcode: 'DRK-TEA',
        cost: 1.05,
        price: 3.00,
        stock: 70,
        category: 'Drinks',
      ),
      Product(
        name: 'Bagel',
        barcode: 'BAK-BAG',
        cost: 0.95,
        price: 2.50,
        stock: 42,
        category: 'Bakery',
      ),
      Product(
        name: 'Croissant',
        barcode: 'BAK-CRO',
        cost: 1.45,
        price: 3.50,
        stock: 35,
        category: 'Bakery',
      ),
      Product(
        name: 'Turkey Sandwich',
        barcode: 'FOD-TUR',
        cost: 4.10,
        price: 8.95,
        stock: 24,
        category: 'Food',
      ),
      Product(
        name: 'Chicken Wrap',
        barcode: 'FOD-WRP',
        cost: 3.35,
        price: 7.75,
        stock: 28,
        category: 'Food',
      ),
      Product(
        name: 'Chocolate Muffin',
        barcode: 'BAK-MUF',
        cost: 1.25,
        price: 3.25,
        stock: 31,
        category: 'Bakery',
      ),
    ];

    for (final category in {for (final product in products) product.category}) {
      await db.insert('categories', {
        'name': category,
      }, conflictAlgorithm: ConflictAlgorithm.ignore);
    }

    for (final product in products) {
      await db.insert('products', product.toMap());
    }
  }

  Future<List<Category>> fetchCategories() async {
    final db = await database;
    final rows = await db.rawQuery('''
      SELECT categories.id, categories.name, COUNT(products.id) AS product_count
      FROM categories
      LEFT JOIN products ON products.category = categories.name
      GROUP BY categories.id, categories.name
      ORDER BY categories.name ASC
    ''');
    return rows.map(Category.fromMap).toList();
  }

  Future<int> insertCategory(Category category) async {
    final db = await database;
    return db.insert(
      'categories',
      category.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<void> updateCategory(Category category, String oldName) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.update(
        'categories',
        {'name': category.name},
        where: 'id = ?',
        whereArgs: [category.id],
      );
      await txn.update(
        'products',
        {'category': category.name},
        where: 'category = ?',
        whereArgs: [oldName],
      );
    });
  }

  Future<void> deleteCategory(Category category) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.delete(
        'products',
        where: 'category = ?',
        whereArgs: [category.name],
      );
      await txn.delete('categories', where: 'id = ?', whereArgs: [category.id]);
    });
  }

  Future<List<Product>> fetchProducts() async {
    final db = await database;
    final rows = await db.query('products', orderBy: 'category ASC, name ASC');
    return rows.map(Product.fromMap).toList();
  }

  Future<int> insertProduct(Product product) async {
    final db = await database;
    return db.insert('products', product.toMap());
  }

  Future<void> updateProduct(Product product) async {
    final db = await database;
    await db.update(
      'products',
      product.toMap(),
      where: 'id = ?',
      whereArgs: [product.id],
    );
  }

  Future<void> deleteProduct(int productId) async {
    final db = await database;
    await db.delete('products', where: 'id = ?', whereArgs: [productId]);
  }

  Future<void> updateProductStock(int productId, int stock) async {
    final db = await database;
    await db.update(
      'products',
      {'stock': stock},
      where: 'id = ?',
      whereArgs: [productId],
    );
  }

  Future<List<Sale>> fetchSales({DateTime? from}) async {
    final db = await database;
    final saleRows = await db.query(
      'sales',
      where: from == null ? null : 'created_at >= ?',
      whereArgs: from == null ? null : [from.toIso8601String()],
      orderBy: 'created_at DESC',
    );

    final sales = <Sale>[];
    for (final saleRow in saleRows) {
      final saleId = saleRow['id'] as int;
      final itemRows = await db.query(
        'sale_items',
        where: 'sale_id = ?',
        whereArgs: [saleId],
      );
      final items = itemRows.map(SaleItem.fromMap).toList();
      sales.add(Sale.fromMap(saleRow, items: items));
    }
    return sales;
  }

  Future<List<ReturnRecord>> fetchReturns() async {
    final db = await database;
    final rows = await db.query('returns', orderBy: 'created_at DESC');
    return rows.map(ReturnRecord.fromMap).toList();
  }

  Future<List<EmployeeAccount>> fetchEmployees() async {
    final db = await database;
    final rows = await db.query('employees', orderBy: 'name ASC');
    return rows.map(EmployeeAccount.fromMap).toList();
  }

  Future<int> insertEmployee(EmployeeAccount employee) async {
    final db = await database;
    return db.insert('employees', employee.toMap());
  }

  Future<void> updateEmployee(EmployeeAccount employee) async {
    final db = await database;
    await db.update(
      'employees',
      employee.toMap(),
      where: 'id = ?',
      whereArgs: [employee.id],
    );
  }

  Future<void> deleteEmployee(int employeeId) async {
    final db = await database;
    await db.delete('employees', where: 'id = ?', whereArgs: [employeeId]);
  }

  Future<EmployeeAccount?> findEmployeeByCredentials({
    required String email,
    required String password,
  }) async {
    final db = await database;
    final rows = await db.query(
      'employees',
      where: 'email = ? AND password = ?',
      whereArgs: [email.trim(), password],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return EmployeeAccount.fromMap(rows.first);
  }

  Future<int> saveSale({
    required List<CartItem> cartItems,
    required double subtotal,
    required double tax,
    required double total,
    required double profit,
    required String paymentMethod,
  }) async {
    final db = await database;

    return db.transaction((txn) async {
      final saleId = await txn.insert(
        'sales',
        Sale(
          createdAt: DateTime.now(),
          subtotal: subtotal,
          tax: tax,
          total: total,
          profit: profit,
          paymentMethod: paymentMethod,
        ).toMap(),
      );

      for (final cartItem in cartItems) {
        final product = cartItem.product;
        final productId = product.id;
        if (productId == null) continue;

        await txn.insert(
          'sale_items',
          SaleItem(
            saleId: saleId,
            productId: productId,
            productName: product.name,
            quantity: cartItem.quantity,
            unitPrice: product.price,
            unitCost: product.cost,
          ).toMap(),
        );

        await txn.update(
          'products',
          {'stock': product.stock - cartItem.quantity},
          where: 'id = ?',
          whereArgs: [productId],
        );
      }

      return saleId;
    });
  }

  Future<void> createReturn({
    required Sale sale,
    required SaleItem item,
    required int quantity,
    required String reason,
  }) async {
    final saleItemId = item.id;
    if (sale.id == null || saleItemId == null || quantity <= 0) return;

    final db = await database;
    final taxRate = sale.subtotal == 0 ? 0 : sale.tax / sale.subtotal;
    final refundAmount = item.unitPrice * quantity * (1 + taxRate);

    await db.transaction((txn) async {
      await txn.insert(
        'returns',
        ReturnRecord(
          saleId: sale.id!,
          saleItemId: saleItemId,
          productId: item.productId,
          productName: item.productName,
          quantity: quantity,
          refundAmount: refundAmount,
          createdAt: DateTime.now(),
          reason: reason,
        ).toMap(),
      );

      await txn.update(
        'sale_items',
        {'returned_quantity': item.returnedQuantity + quantity},
        where: 'id = ?',
        whereArgs: [saleItemId],
      );

      await txn.rawUpdate(
        'UPDATE products SET stock = stock + ? WHERE id = ?',
        [quantity, item.productId],
      );
    });
  }
}
