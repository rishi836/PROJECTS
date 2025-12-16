package com.DAO;

import com.entity.ProductDtls;
import java.util.List;

public interface ProdDAO {

    public boolean addProds(ProductDtls pd);

    public List<ProductDtls> getAllProds();

    public ProductDtls getProdById(int id);

    public boolean updateEditProd(ProductDtls pd);

    public boolean deleteProd(int id);

    public List<ProductDtls> getRecentProduct();

    public List<ProductDtls> getAllRecentProduct();

    public List<ProductDtls> getLeafyGreens();

    public List<ProductDtls> getRootVegetables();

    public List<ProductDtls> getFruitingVegetables();

    public List<ProductDtls> getFruits();

    public List<ProductDtls> getAllLeafyGreens();

    public List<ProductDtls> getAllFruitingVegetables();

    public List<ProductDtls> getAllRootVegetables();

    public List<ProductDtls> getAllFruits();

    public List<ProductDtls> getProdBySearch(String ch);

}
