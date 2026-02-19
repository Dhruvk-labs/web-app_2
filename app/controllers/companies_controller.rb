class CompaniesController < ApplicationController

  def index
    # 
    #find all Company rows
    @companies = Company.all
    # render companies/index view
  end

  def show
    # find a Company
    # render companies/show view with details about Company
    @id = params["id"]
    @company = Company.find_by({"id"=> @id})
    @contacts = Contact.where(company_id: @company&.id)
  end

  def new
    # render view with new Company form
  end

   def create
  #   # start with a new Company
  #   # assign user-entered form data to Company's columns
    company = Company.new
    company["name"] = params["name"] 
    company["city"] = params["city"]
    company["state"] = params["state"]
    company["url"] = "https://apple.com"
    company.save
  #   # save Company row
  #   # redirect user
  redirect_to "/companies"
  end

  # def edit
  #   # find a Company
  #   # render view with edit Company form
  # end

  # def update
  #   # find a Company
  #   # assign user-entered form data to Company's columns
  #   # save Company row
  #   # redirect user
  # end

  # def destroy
  #   # find a Company
  #   # destroy Company row
  #   # redirect user
  # end

end
