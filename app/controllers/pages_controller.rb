class PagesController < ApplicationController
  def home
  end
  def download
    pdf = Prawn::Document.new
    pdf.text "Hello, World!"
    send_data(pdf.render,
      filename: "hello.pdf",
      type: "application/pdf")
  end
  def preview
    pdf = Prawn::Document.new
    pdf.text "Hello, World!"
    pdf.text "This is a preview of the PDF document."
    pdf.start_new_page
    pdf.text "this is a new page"
    100.times do |i|
      pdf.text "This is line #{i}"
    end
    send_data(pdf.render,
        filename: "hello.pdf",
        type: "application/pdf",
        disposition: "inline")
  end
end
