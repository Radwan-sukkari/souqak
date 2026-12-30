import 'package:flutter/material.dart';

import '../../data/models/get_filters_model.dart';
import 'filters_items-(grid)/filters_building_grid.dart';
import 'filters_items-(grid)/filters_car_grid.dart';
import 'filters_items-(grid)/filters_education_grid.dart';
import 'filters_items-(grid)/filters_estate_grid.dart';
import 'filters_items-(grid)/filters_farm_grid.dart';
import 'filters_items-(grid)/filters_mobile_grid.dart';

class FilterHelper {
  static Widget? buildFilterWidget(GetFiltersModel filters) {
    if (_hasValidEstateFilters(filters.estate)) {
      return FiltersEstateGrid(estateFilters: filters.estate!);
    } else if (_hasValidCarFilters(filters.car)) {
      return FiltersCarGrid(carFilters: filters.car!);
    } else if (_hasValidSchoolFilters(filters.school)) {
      return FiltersEducationGrid(schoolFilters: filters.school!);
    } else if (_hasValidElectronicFilters(filters.electronic)) {
      return FiltersMobileGrid(electronicFilters: filters.electronic!);
    } else if (_hasValidBuildingFilters(filters.building)) {
      return FiltersBuildingGrid(buildingFilters: filters.building!);
    } else if (_hasValidFarmFilters(filters.farm)) {
      return FiltersFarmGrid(farmFilters: filters.farm!,);
    }
    return null;
  }

  static bool _hasValidEstateFilters(EstateFilters? estate) {
    if (estate == null) return false;
    return estate.rooms != null ||
        estate.area != null ||
        estate.floorsNumber != null ||
        estate.isFurnished != null ||
        estate.floor != null;
  }

  static bool _hasValidCarFilters(CarFilters? car) {
    if (car == null) return false;
    return car.model != null || car.year != null || car.kilo != null;
  }

  static bool _hasValidSchoolFilters(List<String>? school) {
    return school != null && school.isNotEmpty;
  }

  static bool _hasValidElectronicFilters(ElectronicFilters? electronic) {
    if (electronic == null) return false;
    return electronic.model != null ||
        electronic.brand != null ||
        electronic.year != null;
  }

  static bool _hasValidBuildingFilters(BuildingFilters? building) {
    if (building == null) return false;
    return building.type != null ||
        building.brand != null ||
        (building.options?.isNotEmpty ?? false);
  }

  static bool _hasValidFarmFilters(FarmFilters? farm) {
    if (farm == null) return false;
    return farm.size != null || farm.bedrooms != null || farm.bathrooms != null;
  }
}
