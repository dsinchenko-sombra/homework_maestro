require 'pagy/extras/metadata'

Pagy::DEFAULT[:items] = 10  # default items per page
Pagy::DEFAULT[:metadata] = [:count, :page, :items, :pages]
