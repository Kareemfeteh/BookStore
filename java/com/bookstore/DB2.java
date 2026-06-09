package com.bookstore;
import java.sql.*;

	public class DB2 {
	 

			Connection con;
			
		@SuppressWarnings("unused")
		public DB2(){
			try {
				//load driver
				Class.forName("org.apache.derby.jdbc.EmbeddedDriver");

			System.out.println("Loading Driver");
			
				//establish connection
			con = DriverManager.getConnection("jdbc:derby:db/CCIT2;create=true");
			System.out.println("Connected");
	
			//create statement
			Statement stmt = con.createStatement();
			System.out.println("Statement Created");
	/*
		String sql1 = "CREATE TABLE Book (" +
	                "ISBN INT PRIMARY KEY, " +
	                "Title VARCHAR(50), " +
	                "Author VARCHAR(30), " +
	                "Price INT, " +
	                "Description VARCHAR(500), " +  
	                "Genre VARCHAR(20), " +
	                "StockQuantity INT, " +
	                "URL VARCHAR(500), " +
	                "Rating DOUBLE)";
	  stmt.executeUpdate(sql1);
	  System.out.println("Table 'Book' created successfully.");
	
	  String sql2 = "CREATE TABLE Customers (" +
	                "CustomerID INT NOT NULL GENERATED ALWAYS AS IDENTITY (START WITH 0, INCREMENT BY 1) "
	                + "PRIMARY KEY, " +
	                "UserName VARCHAR(50), " +
	                "Password VARCHAR(50), " +
	                "Email VARCHAR(100), " +
	                "Address VARCHAR(255), " +
	                "OrderHistory VARCHAR(255))";  
	  stmt.executeUpdate(sql2);
	  System.out.println("Table 'Customer' created successfully.");


	  String sql4 = "CREATE TABLE ShoppingCart (" +
	                "CartID INT PRIMARY KEY, " +
	                "CustomerID INT, " +
	                "List VARCHAR(255), " + 
	                "FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID))";
	  stmt.executeUpdate(sql4);
	  System.out.println("Table 'ShoppingCart' created successfully.");


	  String sql5 = "CREATE TABLE Orders (" +
	                "OrderID INT NOT NULL GENERATED ALWAYS AS IDENTITY (START WITH 0, INCREMENT BY 1), " +
	                "CustomerID INT, " +
	                "ListofBooks INT, " +
	                "OrderDate DATE, " +
	                "ShippingAddress VARCHAR(255), " +
	                "PaymentStatus VARCHAR(20), " +
	                "TotalPrice INT, " +
	                "FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID))";
	  stmt.executeUpdate(sql5);
	  System.out.println("Table 'Order' created successfully.");
		
			 String sql6 = "CREATE TABLE Admin (" +
		                "UName VARCHAR(50), " +
		                "Password VARCHAR(20)) " ;
		  stmt.executeUpdate(sql6);
		  System.out.println("Table 'Admin' created successfully.");
		*/
			}catch(ClassNotFoundException e) {
				e.printStackTrace();
				
			}catch(SQLException e) {
				e.printStackTrace();
				
			}finally {
				try {
					
					//Close Connection
					if (con != null)
						con.close();
				}catch(SQLException e) {
					e.printStackTrace();
				}
			}
				
		}
		
		public boolean confirmCustomer(String username, String password ) {
			
			 try {
	                // Establish connection
	                Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
	                con= DriverManager.getConnection("jdbc:derby:db/CCIT2;create=true");

	                // Query the database
	                String sql = "SELECT * FROM Customer WHERE UserName = ? AND Password = ?";
	                PreparedStatement stmt = con.prepareStatement(sql);
	                stmt.setString(1, username);
	                stmt.setString(2, password);
	                ResultSet rs = stmt.executeQuery();

	                if (rs.next()) {
	                   return true;
	                }

	                rs.close();
	                stmt.close();
	            } catch (Exception e) {
	                System.out.println("<p>Error: " + e.getMessage() + "</p>");
	            } finally {
	                if (con != null) {
	                    try {
	                        con.close();
	                    } catch (SQLException e) {
	                        System.out.println("<p>Error closing connection: " + e.getMessage() + "</p>");
	                    }
	                }
	            }
			 return false;
	        }
		
		
		public boolean updateBookPrice(int isbn, int price) throws SQLException {
	        try {
	            con = DriverManager.getConnection("jdbc:derby:db/CCIT2;create=true");
	            System.out.println("Connected");

	            PreparedStatement pst = con.prepareStatement(
	                "UPDATE Book SET price = ?  WHERE ISBN = ?"
	            );
	           
	            pst.setInt(1, price);
	            pst.setInt(2, isbn);
	            int rowsUpdated = pst.executeUpdate();
	            return rowsUpdated > 0;
	        } catch (SQLException e) {
	            e.printStackTrace();
	        } finally {
	            con.close();
	        }
	        return false;
	    }
		
		void deleteBook(int isbn){
			try {
					
				//Establish Connection
				con = DriverManager.getConnection("jdbc:derby:db//CCIT2;create = true");
				
				//Create Statement 
				String sql = "SELECT * FROM Book WHERE(ISBN = ?)";
				PreparedStatement pstmt = con.prepareStatement(sql);
				pstmt.setInt(1,isbn);
				
				//Execute Statement
				ResultSet rs = pstmt.executeQuery();
				if (!rs.next()) {
					System.out.print("Book Not Found");
				}
				else {
					String sqldelete = "DELETE FROM Book WHERE(ISBN = ?)";
					PreparedStatement pstmtdelete= con.prepareStatement(sqldelete);
					pstmtdelete.setInt(1,isbn);
					pstmtdelete.executeUpdate();
				}
				
				}catch(SQLException e) {
					e.printStackTrace();
				}finally {
					try {
						//Close Connection
						con.close();
					}catch(SQLException e){
						e.printStackTrace();
					}
				}
		}
		public boolean addBook(Book book) {
		    boolean isAdded = false; // Flag to track the success of the operation
		    try {
		        // Establish database connection
		        con = DriverManager.getConnection("jdbc:derby:db/CCIT2;create=true");
		        System.out.println("Connected");

		        // Prepare the SQL statement
		        PreparedStatement pst = con.prepareStatement(
		            "INSERT INTO Book (ISBN, Title, Author, price, description, genre, stockQuantity, Rating) VALUES (?, ?, ?, ?, ?, ?, ?, ?)"
		        );

		        // Set parameters
		        pst.setInt(1, book.getISBN());
		        pst.setString(2, book.getTitle());
		        pst.setString(3, book.getAuthor());
		        pst.setInt(4, book.getPrice());
		        pst.setString(5, book.getDescription());
		        pst.setString(6, book.getGenre());
		        pst.setInt(7, book.getStockQuantity());
		        pst.setDouble(8, book.getRating());

		        // Execute the update and check rows affected
		        int rowsAffected = pst.executeUpdate();
		        if (rowsAffected > 0) {
		            isAdded = true; // Successfully added the book
		        }
		    } catch (SQLException e) {
		        e.printStackTrace();
		    } finally {
		        try {
		            // Close the connection
		            if (con != null) {
		                con.close();
		            }
		        } catch (SQLException e) {
		            e.printStackTrace();
		        }
		    }
		    return isAdded; // Return the success flag
		}

		
		public Book searchOrder(int ID) {
		    Book book = null; 
		    try {
				     
			       con = DriverManager.getConnection("jdbc:derby:db/CCIT2;create=true");
			       System.out.println("Connected");

				   
				      PreparedStatement pst = con.prepareStatement(
				          "SELECT * FROM Book WHERE Title = ?"
				      );
				      pst.setInt(1, ID); 

				        // Execute the query
				      ResultSet rs = pst.executeQuery();
				        
				       
				 if (rs.next()) {
				          // If a book is found, create a new Book object with the retrieved data
				          System.out.print("Title:"+
				        rs.getInt("OrderID")+"\nAuthor: "+
				        rs.getInt("CustomerID")+"\nDescription: "+
				        rs.getInt("ListofBooks")+"\nGenre: "+
				        rs.getDate("OrderDate")+"\nPrice: "+
				        rs.getString("ShippingAddress")+"\nStock: "+
				        rs.getString("PaymentStatus")+"\nRating: "+
				        rs.getInt("TotalPrice")
				      );
				   } else {
				       System.out.println("No book found with Title: " );
				    }
				    }catch (SQLException e) {
				        e.printStackTrace(); // Print any SQL exceptions
				    } finally {
				        try {
							con.close();
						} catch (SQLException e) {
							// TODO Auto-generated catch block
							e.printStackTrace();
						} // Ensure the connection is closed
				    }
				    return book; // Return the found book or null if not found
				}
		public void addOrder(Order order) {
			   try {
				con = DriverManager.getConnection("jdbc:derby:db/CCIT2;create=true");
				System.out.println("Connected");
				PreparedStatement pst=con.prepareStatement("insert into \"Order\"(Orderid,CustomerID,ListofBooks,OrderDate,ShippingAddress,paymentStatus,TotalPrice)Values(?,?,?,?,?,?,?)");
		 	    pst.setInt(1, order.getOrderid());
	    	    pst.setInt(2, order.getUS().getCustomerID());
			    pst.setInt(3, order.getListofBooks());
			    pst.setDate(4, order.getOrderDate());
			    pst.setString(5, order.getShippingAddress());
			    pst.setString(6, order.getPaymentStatus());
			    pst.setInt(7, order.getTotalPrice());        
			    	        
			    pst.executeUpdate();      
			    	
			    }
			    	catch(SQLException e) {
						e.printStackTrace();
						
					}finally {
						try {
							
							//Close Connection
							if (con != null)
								con.close();
						}catch(SQLException e) {
							e.printStackTrace();
						}
						
					}
					
				}
		public void deleteorder(Order order) {
			try {
				con = DriverManager.getConnection("jdbc:derby:db/CCIT2;create=true");
				 System.out.println("Connected");
				 PreparedStatement pst=con.prepareStatement("delete FROM \"Order\" WHERE OrderID=?");
				 pst.setInt(1,order.getOrderid());
				 int rowsDeleted = pst.executeUpdate();
		            if (rowsDeleted > 0) {
		                System.out.println("order deleted successfully.");
		            }
		            else {
		            	System.out.println("order not deleted");
		            }
		            }
		            catch (SQLException e) {
		                e.printStackTrace();
		            }finally {
						try {
							
							//Close Connection
							if (con != null)
								con.close();
						}catch(SQLException e) {
							e.printStackTrace();
						}
						}
		}
		public boolean updateOrder(Order order) {
	        try {
	            con = DriverManager.getConnection("jdbc:derby:db/CCIT2;create=true");
	            System.out.println("Connected");

	            PreparedStatement pst = con.prepareStatement(
	                "UPDATE \"Order\" SET CustomerID = ? , ListofBooks = ?, OrderDate = ? ,ShippingAddress = ?, PaymentStatus = ?,TotalPrice = ? WHERE Orderid = ?"
	            );
	            pst.setInt(1, order.getUS().getCustomerID());
	            pst.setInt(2, order.getListofBooks());
	            pst.setDate(3, order.getOrderDate());
	            pst.setString(4, order.getShippingAddress());
	            pst.setString(5, order.getPaymentStatus());
	            pst.setInt(6, order.getTotalPrice());
	            
	            pst.setInt(7, order.getOrderid());

	            int rowsUpdated = pst.executeUpdate();
	            return rowsUpdated > 0;
	        } catch (SQLException e) {
	            e.printStackTrace();
	        } finally {
	           try {
				con.close();
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
	        }
	        return false;
	    }
		
		void displayOrderDetails(Order o) {
			 try {
			     
			       con = DriverManager.getConnection("jdbc:derby:db/CCIT2;create=true");
			       System.out.println("Connected");

				   
				      PreparedStatement pst = con.prepareStatement(
				          "SELECT * FROM \"Order\" WHERE OrderID = ?"
				      );
				      pst.setInt(1, o.getOrderid()); 

				        // Execute the query
				      ResultSet rs = pst.executeQuery();
				        
				       
				 if (rs.next()) {
				          // If a book is found, create a new Book object with the retrieved data
				          System.out.print("Order ID:"+
				        rs.getInt("OrderID")+"\nCustomer ID: "+
				        rs.getInt("CustomerID")+"\nNumber Of Books: "+
				        rs.getInt("ListofBooks")+"\nOrder Date: "+
				        rs.getDate("OrderDate")+"\nShipping Address: "+
				        rs.getString("ShippingAddress")+"\nPayment Status: "+
				        rs.getString("PaymentStatus")+"\nTotal Price: "+
				        rs.getInt("TotalPrice")
				      );
				   } else {
				       System.out.println("No Order found with ID:" + o.getOrderid());
				    }
				    }catch (SQLException e) {
				        e.printStackTrace(); // Print any SQL exceptions
				    } finally {
				        try {
							con.close();
						} catch (SQLException e) {
							// TODO Auto-generated catch block
							e.printStackTrace();
						} // Ensure the connection is closed
				    }
					    // Return the found book or null if not found
					}
		
		
		public void addCustomer (Customer c) {
	    	try {
				con = DriverManager.getConnection("jdbc:derby:db/CCIT2;create=true");
				 System.out.println("Connected");
					PreparedStatement pst=con.prepareStatement("insert into Customers(UserName, Password,Email,address,OrderHistory)Values(?,?,?,?,?)");
	    	        pst.setString(1, c.getUserName());
	    	        pst.setString(2, c.getPassword());
	    	        pst.setString(3, c.getEmail());
	    	        pst.setString(4, c.getAddress());
	    	        pst.setString(5, c.getOrderHistory());
	    	      
	    	        pst.executeUpdate();      
	    	
	    }
	    	catch(SQLException e) {
				e.printStackTrace();
				
			}finally {
				try {
					
					//Close Connection
					if (con != null)
						con.close();
				}catch(SQLException e) {
					e.printStackTrace();
				}
				
			}
			
		}
		public void deleteCustomer(Customer customer) {
		    try {
		        con = DriverManager.getConnection("jdbc:derby:db/CCIT2;create=true");
		        System.out.println("Connected");

		        // Step 1: Delete related rows in other tables
		        String deletePayments = "DELETE FROM Payment WHERE CustomerID = ?";
		        PreparedStatement pst1 = con.prepareStatement(deletePayments);
		        pst1.setInt(1, customer.getCustomerID());
		        pst1.executeUpdate();

		        String deleteOrders = "DELETE FROM \"Order\" WHERE CustomerID = ?";
		        PreparedStatement pst2 = con.prepareStatement(deleteOrders);
		        pst2.setInt(1, customer.getCustomerID());
		        pst2.executeUpdate();

		        String deleteCarts = "DELETE FROM ShoppingCart WHERE CustomerID = ?";
		        PreparedStatement pst3 = con.prepareStatement(deleteCarts);
		        pst3.setInt(1, customer.getCustomerID());
		        pst3.executeUpdate();

		        // Step 2: Delete the customer
		        String deleteCustomer = "DELETE FROM Customer WHERE CustomerID = ?";
		        PreparedStatement pst4 = con.prepareStatement(deleteCustomer);
		        pst4.setInt(1, customer.getCustomerID());
		        int rowsDeleted = pst4.executeUpdate();

		        if (rowsDeleted > 0) {
		            System.out.println("Customer deleted successfully.");
		        } else {
		            System.out.println("Customer not found.");
		        }

		    } catch (SQLException e) {
		        e.printStackTrace();
		    } finally {
		        try {
		            if (con != null && !con.isClosed()) {
		                con.close();
		            }
		        } catch (SQLException e) {
		            e.printStackTrace();
		        }
		    }
		    
		}
		    public void addAdmin (Admin a) {
		    	try {
					con = DriverManager.getConnection("jdbc:derby:db/CCIT2;create=true");
					 System.out.println("Connected");
						PreparedStatement pst=con.prepareStatement("insert into Admin(UName,Password)Values(?,?)");
						
		    	        pst.setString(1, a.getUName());
		    	        pst.setString(2, a.getPassword());
		    	       
		    	      
		    	        pst.executeUpdate();      
		    	
		    }catch(SQLException e) {
				e.printStackTrace();
				
			}finally {
				try {
					
					//Close Connection
					if (con != null)
						con.close();
				}catch(SQLException e) {
					e.printStackTrace();
				}
				
			}
		}
	
		public static void main(String[] args) {
			// TODO Auto-generated method stub
			DB2 db = new DB2();	
			//Customer c = new Customer("JanaEhab","Jana","  ","new cairo","  ");
			//Customer c1 = new Customer(1,"Ahmed Tarek","Ahmed","  ","new cairo","  ");
			//Customer c2 = new Customer(2,"JanaEhab","Jana","  ","new cairo","  ");
			
			Admin a = new Admin("Admin","Password");
			//db.addAdmin(a);
			//db.searchBook("One Of Us Is Lying");
			//db.deleteBook(123);
			//if(db.confirmCustomer("JanaEhab","Jana")) {
			//	System.out.println("found");
			//}
			db.searchOrder(0);
			}
	}