import { Component, OnInit } from '@angular/core';
import { RouterOutlet } from '@angular/router';
import { HttpClient } from '@angular/common/http';
import { CommonModule } from '@angular/common';

interface ContentData {
  title: string;
  subtitle: string;
  features: string[];
  stats: {
    angularVersion: string;
    dotnetVersion: string;
    lastUpdated: string;
    status: string;
  };
  links: Array<{
    title: string;
    url: string;
  }>;
}

interface Feature {
  name: string;
  description: string;
  icon: string;
  status: string;
}

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [RouterOutlet, CommonModule],
  templateUrl: './app.component.html',
  styleUrl: './app.component.css'
})
export class AppComponent implements OnInit {
  title = 'Loading...';
  contentData: ContentData | null = null;
  features: Feature[] = [];
  loading = true;
  error = false;

  constructor(private http: HttpClient) {}

  ngOnInit() {
    this.loadContent();
    this.loadFeatures();
  }

  loadContent() {
    this.http.get<ContentData>('https://localhost:44351/api/content')
      .subscribe({
        next: (data) => {
          this.contentData = data;
          this.title = data.title;
          this.loading = false;
        },
        error: (err) => {
          console.error('Error loading content:', err);
          this.error = true;
          this.loading = false;
          this.title = 'Error loading content';
        }
      });
  }

  loadFeatures() {
    this.http.get<Feature[]>('https://localhost:44351/api/content/features')
      .subscribe({
        next: (data) => {
          this.features = data;
        },
        error: (err) => {
          console.error('Error loading features:', err);
        }
      });
  }

  refreshContent() {
    this.loading = true;
    this.error = false;
    this.loadContent();
    this.loadFeatures();
  }
}
