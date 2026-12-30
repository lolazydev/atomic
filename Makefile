apps += Atomic::App
app_headers += apps/atomic/include/app.h

apps_src += $(addprefix apps/atomic/src/,\
  	app.cpp \
	atoms.cpp \
	table_controller.cpp \
	table_lines_view.cpp \
	atomic_cell.cpp \
	atom_info.cpp \
	list_controller.cpp \
	list_atomic_cell.cpp \
	message_table_cell_with_expression_with_copy.cpp \
)

i18n_files += $(call i18n_with_universal_for,atomic/i18n/base) $(call i18n_with_universal_for,atomic/i18n/atomsName)

$(eval $(call depends_on_image,apps/atomic/src/app.cpp,apps/atomic/asset/atomic_icon.png))
