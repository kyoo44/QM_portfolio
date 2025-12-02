from django.shortcuts import render


def portfolio_view(request):
    context = {}
    return render(request, 'portfolio.html', context)