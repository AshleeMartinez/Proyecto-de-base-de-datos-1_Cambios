namespace FarmaciaMia
{
    partial class Form1
    {
        /// <summary>
        /// Variable del diseñador necesaria.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Limpiar los recursos que se estén usando.
        /// </summary>
        /// <param name="disposing">true si los recursos administrados se deben desechar; false en caso contrario.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Código generado por el Diseñador de Windows Forms

        /// <summary>
        /// Método necesario para admitir el Diseñador. No se puede modificar
        /// el contenido de este método con el editor de código.
        /// </summary>
        private void InitializeComponent()
        {
            System.ComponentModel.ComponentResourceManager resources = new System.ComponentModel.ComponentResourceManager(typeof(Form1));
            this.label1 = new System.Windows.Forms.Label();
            this.label2 = new System.Windows.Forms.Label();
            this.logintxt = new System.Windows.Forms.TextBox();
            this.passwordtxt = new System.Windows.Forms.TextBox();
            this.loginbtn = new System.Windows.Forms.Button();
            this.ojoabierto = new System.Windows.Forms.PictureBox();
            this.ojocerrado = new System.Windows.Forms.PictureBox();
            this.roundedPanel = new System.Windows.Forms.Panel();
            this.pictureBox1 = new System.Windows.Forms.PictureBox();
            this.label3 = new System.Windows.Forms.Label();
            this.comboBox1 = new System.Windows.Forms.ComboBox();
            ((System.ComponentModel.ISupportInitialize)(this.ojoabierto)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.ojocerrado)).BeginInit();
            this.roundedPanel.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.pictureBox1)).BeginInit();
            this.SuspendLayout();
            // 
            // label1
            // 
            this.label1.AutoSize = true;
            this.label1.BackColor = System.Drawing.SystemColors.InactiveCaption;
            this.label1.Font = new System.Drawing.Font("Times New Roman", 16.2F, System.Drawing.FontStyle.Italic, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.label1.ForeColor = System.Drawing.Color.Black;
            this.label1.Location = new System.Drawing.Point(23, 105);
            this.label1.Margin = new System.Windows.Forms.Padding(4, 0, 4, 0);
            this.label1.Name = "label1";
            this.label1.Size = new System.Drawing.Size(107, 33);
            this.label1.TabIndex = 0;
            this.label1.Text = "Usuario";
            // 
            // label2
            // 
            this.label2.AutoSize = true;
            this.label2.BackColor = System.Drawing.SystemColors.InactiveCaption;
            this.label2.Font = new System.Drawing.Font("Times New Roman", 16.2F, System.Drawing.FontStyle.Italic, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.label2.ForeColor = System.Drawing.Color.Black;
            this.label2.Location = new System.Drawing.Point(4, 166);
            this.label2.Margin = new System.Windows.Forms.Padding(4, 0, 4, 0);
            this.label2.Name = "label2";
            this.label2.Size = new System.Drawing.Size(146, 33);
            this.label2.TabIndex = 1;
            this.label2.Text = "Contraseña";
            // 
            // logintxt
            // 
            this.logintxt.Font = new System.Drawing.Font("Arial Narrow", 14.25F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.logintxt.Location = new System.Drawing.Point(155, 105);
            this.logintxt.Margin = new System.Windows.Forms.Padding(4, 4, 4, 4);
            this.logintxt.Name = "logintxt";
            this.logintxt.Size = new System.Drawing.Size(171, 35);
            this.logintxt.TabIndex = 2;
            // 
            // passwordtxt
            // 
            this.passwordtxt.Font = new System.Drawing.Font("Arial Narrow", 14.25F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.passwordtxt.Location = new System.Drawing.Point(155, 164);
            this.passwordtxt.Margin = new System.Windows.Forms.Padding(4, 4, 4, 4);
            this.passwordtxt.Name = "passwordtxt";
            this.passwordtxt.Size = new System.Drawing.Size(171, 35);
            this.passwordtxt.TabIndex = 3;
            this.passwordtxt.UseSystemPasswordChar = true;
            // 
            // loginbtn
            // 
            this.loginbtn.BackColor = System.Drawing.SystemColors.ActiveCaption;
            this.loginbtn.Cursor = System.Windows.Forms.Cursors.Hand;
            this.loginbtn.FlatStyle = System.Windows.Forms.FlatStyle.Flat;
            this.loginbtn.Font = new System.Drawing.Font("Baskerville Old Face", 19.8F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.loginbtn.ForeColor = System.Drawing.Color.Black;
            this.loginbtn.Location = new System.Drawing.Point(115, 257);
            this.loginbtn.Margin = new System.Windows.Forms.Padding(4, 4, 4, 4);
            this.loginbtn.Name = "loginbtn";
            this.loginbtn.Size = new System.Drawing.Size(133, 48);
            this.loginbtn.TabIndex = 4;
            this.loginbtn.Text = "Entrar";
            this.loginbtn.UseVisualStyleBackColor = false;
            this.loginbtn.Click += new System.EventHandler(this.loginbtn_Click);
            // 
            // ojoabierto
            // 
            this.ojoabierto.Image = global::FarmaciaMia.Properties.Resources.ojo;
            this.ojoabierto.Location = new System.Drawing.Point(381, 204);
            this.ojoabierto.Margin = new System.Windows.Forms.Padding(4, 4, 4, 4);
            this.ojoabierto.Name = "ojoabierto";
            this.ojoabierto.Size = new System.Drawing.Size(29, 27);
            this.ojoabierto.SizeMode = System.Windows.Forms.PictureBoxSizeMode.Zoom;
            this.ojoabierto.TabIndex = 6;
            this.ojoabierto.TabStop = false;
            this.ojoabierto.Visible = false;
            this.ojoabierto.Click += new System.EventHandler(this.ojoabierto_Click);
            // 
            // ojocerrado
            // 
            this.ojocerrado.BackColor = System.Drawing.SystemColors.InactiveCaption;
            this.ojocerrado.Image = global::FarmaciaMia.Properties.Resources.cerrar_ojo;
            this.ojocerrado.Location = new System.Drawing.Point(381, 204);
            this.ojocerrado.Margin = new System.Windows.Forms.Padding(4, 4, 4, 4);
            this.ojocerrado.Name = "ojocerrado";
            this.ojocerrado.Size = new System.Drawing.Size(29, 27);
            this.ojocerrado.SizeMode = System.Windows.Forms.PictureBoxSizeMode.Zoom;
            this.ojocerrado.TabIndex = 7;
            this.ojocerrado.TabStop = false;
            this.ojocerrado.Click += new System.EventHandler(this.ojocerrado_Click);
            // 
            // roundedPanel
            // 
            this.roundedPanel.BackColor = System.Drawing.SystemColors.InactiveCaption;
            this.roundedPanel.BorderStyle = System.Windows.Forms.BorderStyle.Fixed3D;
            this.roundedPanel.Controls.Add(this.comboBox1);
            this.roundedPanel.Controls.Add(this.label3);
            this.roundedPanel.Controls.Add(this.label1);
            this.roundedPanel.Controls.Add(this.pictureBox1);
            this.roundedPanel.Controls.Add(this.passwordtxt);
            this.roundedPanel.Controls.Add(this.loginbtn);
            this.roundedPanel.Controls.Add(this.label2);
            this.roundedPanel.Controls.Add(this.logintxt);
            this.roundedPanel.Location = new System.Drawing.Point(45, 30);
            this.roundedPanel.Margin = new System.Windows.Forms.Padding(4, 4, 4, 4);
            this.roundedPanel.Name = "roundedPanel";
            this.roundedPanel.Size = new System.Drawing.Size(403, 350);
            this.roundedPanel.TabIndex = 8;
            // 
            // pictureBox1
            // 
            this.pictureBox1.Image = global::FarmaciaMia.Properties.Resources.log;
            this.pictureBox1.Location = new System.Drawing.Point(95, 20);
            this.pictureBox1.Margin = new System.Windows.Forms.Padding(4, 4, 4, 4);
            this.pictureBox1.Name = "pictureBox1";
            this.pictureBox1.Size = new System.Drawing.Size(188, 77);
            this.pictureBox1.SizeMode = System.Windows.Forms.PictureBoxSizeMode.Zoom;
            this.pictureBox1.TabIndex = 4;
            this.pictureBox1.TabStop = false;
            // 
            // label3
            // 
            this.label3.AutoSize = true;
            this.label3.BackColor = System.Drawing.SystemColors.InactiveCaption;
            this.label3.Font = new System.Drawing.Font("Times New Roman", 16.2F, System.Drawing.FontStyle.Italic, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.label3.ForeColor = System.Drawing.Color.Black;
            this.label3.Location = new System.Drawing.Point(96, 208);
            this.label3.Margin = new System.Windows.Forms.Padding(4, 0, 4, 0);
            this.label3.Name = "label3";
            this.label3.Size = new System.Drawing.Size(54, 33);
            this.label3.TabIndex = 5;
            this.label3.Text = "Rol";
            // 
            // comboBox1
            // 
            this.comboBox1.FormattingEnabled = true;
            this.comboBox1.Items.AddRange(new object[] {
            "Administrador",
            "Cajero"});
            this.comboBox1.Location = new System.Drawing.Point(157, 216);
            this.comboBox1.Name = "comboBox1";
            this.comboBox1.Size = new System.Drawing.Size(121, 24);
            this.comboBox1.TabIndex = 6;
            // 
            // Form1
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(8F, 16F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.BackColor = System.Drawing.SystemColors.HighlightText;
            this.ClientSize = new System.Drawing.Size(492, 437);
            this.Controls.Add(this.ojocerrado);
            this.Controls.Add(this.ojoabierto);
            this.Controls.Add(this.roundedPanel);
            this.Icon = ((System.Drawing.Icon)(resources.GetObject("$this.Icon")));
            this.Margin = new System.Windows.Forms.Padding(4, 4, 4, 4);
            this.Name = "Form1";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Load += new System.EventHandler(this.Form1_Load);
            ((System.ComponentModel.ISupportInitialize)(this.ojoabierto)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.ojocerrado)).EndInit();
            this.roundedPanel.ResumeLayout(false);
            this.roundedPanel.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.pictureBox1)).EndInit();
            this.ResumeLayout(false);

        }

        #endregion

        private System.Windows.Forms.Label label1;
        private System.Windows.Forms.Label label2;
        private System.Windows.Forms.TextBox logintxt;
        private System.Windows.Forms.TextBox passwordtxt;
        private System.Windows.Forms.Button loginbtn;
        private System.Windows.Forms.PictureBox ojoabierto;
        private System.Windows.Forms.PictureBox ojocerrado;
        private System.Windows.Forms.Panel roundedPanel;
        private System.Windows.Forms.PictureBox pictureBox1;
        private System.Windows.Forms.Label label3;
        private System.Windows.Forms.ComboBox comboBox1;
    }
}

