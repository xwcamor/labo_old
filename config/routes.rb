
 
Rails.application.routes.draw do

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"
 
  #  Bloquea accesos maliciosos
  # constraints lambda { |req| req.path.match?(/^\/\.(env|git|bak|dist|php|sql|ini|log|htaccess|htpasswd)/) } do
  #   match '*path', to: proc { [403, {}, ['Forbidden']] }, via: :all
  # end


  # constraints lambda { |req| req.path.match?(/^\/\.(env|git|bak|dist|php|sql|ini|log|htaccess|htpasswd)/) } do
  #   match '*path', to: 'errors#forbidden', via: :all
  # end

  

  # Txt Management routes 
  namespace :audit_management do  
    resources :audits do
      match 'data_json',  :via => [:get], :on => :collection   
      match 'search',   :via => [:post,:get], :on => :collection      
    end
  end

  namespace :json_management do  
    resources :transformers   do
      match 'step1', :via => [ :get] , :on => :collection
      match 'search',   :via => [:post,:get], :on => :collection
    end

    resources :trapp_import_transformers, :trapp_import_cromas, :trapp_import_fiquis, :trapp_import_furanos do
      match 'step1', :via => [ :get] , :on => :collection
      match 'step2', :via => [ :post] , :on => :collection
      match 'search',   :via => [:post,:get], :on => :collection
    end
  end

  namespace :report_management do
    resources :rems ,:reports ,:fims, :jobs, :ents,:rlabs, :otds do
      match 'search',     :via => [:post,:get], :on => :collection
    end
  end

  namespace :conditions_management do
    resources :cromas ,:fiquis,:pcbs,:inhibidores
  end
  

  # Income tests
  namespace :stock_management do
    resources :stocks, :stock_details, :stock_units  do
      match 'delete',   :via => [:get]                 
      match 'historical',   :via => [:get]   
    end
  end

  # Income tests
  namespace :im_management do
    resources :rem_signatures,:rem_user_signatures,:samplers,:transformers,:transformer_uploads, :marks,:transformer_types,:oil_types,
              :transformer_oil_marks,:conmutation_types,:transformer_preservations,
              :transformer_oil_units,:transformer_points, :reports, 
              :cro_temperatures, :fiq_temperatures, :stickers,:automates  do
      match 'delete',     :via => [:get]     
      match 'data_json',  :via => [:get], :on => :collection           
      match 'search',     :via => [:post,:get], :on => :collection                  
    end
    
    resources :import_transformers do
      match 'step1',  :via => [:get], :on => :collection
      match 'step2',  :via => [:get,:post], :on => :collection
      match 'step2s', :via => [:get,:post], :on => :collection
      match 'step3',  :via => [:get,:post], :on => :collection
      match 'step4',  :via => [:get,:post], :on => :collection
      match 'steps_done', :via => [:get,:post], :on => :collection
    end
    
    resources :customers do
      match 'data_json',  :via => [:get], :on => :collection      
      match 'delete',     :via => [:get] 
      resources :transformer_uploads
      resources :import_transformers
    end

    resources :rems,:rem_fulls do
      match 'update_data',   :via => [:post] 
      match 'update_state',  :via => [:post] 
      match 'delete',   :via => [:get] 
      match 'validate', :via => [:get] 
      match 'approve',  :via => [:get] 
      match 'admin',    :via => [:get] 
      match 'show_reports',   :via => [:get]       
      match 'partial_report',:via => [:get] 
      match 'search',   :via => [:post,:get], :on => :collection
      resources :rem_reports
      resources :automates, only: [:new, :create]

    end      

    resources :rem_correlatives do
      match 'edit_jobs'      ,   :via => [:get] 
      match 'print_correlative', :via => [:get] 
      match 'add_details',       :via => [:get] 
      match 'delete'         ,   :via => [:get] 
    end

    resources :rem_reports do
      match 'update_data',   :via => [:post]       
      match 'delete',   :via => [:get] 
      match 'validate', :via => [:get] 
      match 'customer_evidence', :via => [:get] 
      match 'load_add_details', :via => [:get]       
      match 'add_details', :via => [:get] 
      match 'add_signatures', :via => [:get] 
      match 'add_details_autodiagnostic', :via => [:post] 
    end 
    
    resources :rem_report_details 


  end
  
  # PR Management routes 
  namespace :pr_management do 
    namespace :configurations do
      resources :category_details, :category_detail_types, :category_subdetails, :category_subdetail_types do 
        match 'delete',   :via => [:get] 
        #match 'search',   :via => [:post,:get], :on => :collection        
      end      
    end

    namespace :templates do
      resources :patrons#, :lab_details
      resources :imports
      resources :patron_tendences
      resources :lab_category_details do
        resources :labs, :patrons, :tendences  do #, :lab_details , :patrons , :admins do 
          match 'delete',   :via => [:get] 
          match 'validate', :via => [:get] 
          match 'search',   :via => [:post,:get], :on => :collection   
          resources   :lab_details do
            match 'delete',   :via => [:get] 
            match 'search',   :via => [:post,:get], :on => :collection               
          end
        end
       
      end   
    end

    namespace :admin_templates do
      resources :patrons#, :lab_details
      resources :imports
      resources :lab_category_details do
        resources :labs, :patrons do #, :lab_details , :patrons , :admins do 
          match 'delete',   :via => [:get] 
          match 'validate', :via => [:get] 
          #match 'search',   :via => [:post,:get], :on => :collection   
          resources   :lab_details do
            match 'delete',   :via => [:get] 
          #  match 'search',   :via => [:post,:get], :on => :collection               
          end
        end
      end   
    end
  end


  # TRAPP management
  namespace :trapp_management do
    resources :import_transformers, :import_cromas, :import_fiquis, :import_furanos  do
      match 'step1', :via => [:get], :on => :collection
      match 'step2', :via => [:get,:post], :on => :collection
      match 'step3', :via => [:get,:post], :on => :collection
      match 'step4', :via => [:get,:post], :on => :collection
      match 'steps_done', :via => [:get,:post], :on => :collection
    end   
  end

 

  # Country Management routes 
  #namespace :country_management do
  #  resources :countries do
  #    match 'search', :via => [:post,:get], :on => :collection
  #  end   
  #end

  # User Management routes 
  namespace :user_management do
    resources :authentications, :profiles, :accesses, :grants, :audits do
      match 'search', :via => [:post,:get], :on => :collection
    end   

    resources :users do
      match 'search',         :via => [:post,:get], :on => :collection
      match 'change_password',:via => [:get]   
      match 'save_password'  ,:via => [:post], :on => :collection       
      resources :user_accesses  , except: [:index]       
    end    
  end 

  # Config Management routes
  namespace :configuration_management do
    resources :configurations
    resources :countries do
      match 'delete',   :via => [:get]       
    end       
  end

  ######################
 
  get "signed_out" => "user_management/authentications#signed_out"


  get "forgot_password" => "user_management/authentications#forgot_password"
  get "password_sent" => "user_management/authentications#password_sent"
  put "forgot_password" => "user_management/authentications#send_password_reset_instructions"
  get "password_reset" => "user_management/authentications#password_reset"
  put "password_reset" => "user_management/authentications#new_password"

  #Root Configuration
  root 'user_management/authentications#new'

  get "/terms",   to: "static#terms"
  get "/privacy", to: "static#privacy"
  
  match '/404',       to: 'errors#not_found', via: :all
  match '/500',       to: 'errors#internal_server_error', via: :all
  match '/forbidden', to: 'errors#forbidden', via: :all

  
 
end
