class PagesController < ApplicationController
 def home                                                               
      @articles = NewsApiService.new.top_headlines(page_size: 6)
    end                                                                    
                  
    def today_news
      @articles = NewsApiService.new.top_headlines(page_size: 12)
    end                                                                    
   
    def world_news                                                         
      @articles = NewsApiService.new.world_news(page_size: 12)
    end

  
  def about
  end

  def ruby
  end

  def howtorun
  end

  def railis
  end
end

