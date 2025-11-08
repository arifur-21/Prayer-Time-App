

import '../../presentation/bloc/prayer_time_state.dart';

class ApiResponse<T>{

  Status? status;
  T? data;
  String? message;

  ApiResponse(this.status, this.data, this.message);

ApiResponse.loading(): status = Status.loading;
ApiResponse.successful(this.data): status = Status.success;
ApiResponse.error(this.message): status = Status.error;

}