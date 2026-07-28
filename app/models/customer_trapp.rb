class CustomerTrapp < ActiveRecord::Base
  establish_connection(:primary2)
  self.table_name = 'tr_app_development.customers'
end