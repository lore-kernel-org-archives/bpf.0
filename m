Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798668413;
	b=mm6YTS9E6hzaopXaworjMQHyy8smh2sqfsPUXOmIAGFS7UPiDP417oDijcLdJE41vJa6
	 0Kxr97TXPqSLuCiiso2PUL5bpgsub9jQgbVYZkPB9Ub1OCtSyTQr6GaEz10GidrooeWbS
	 w+bMtBTdGk5tO1HH2VMZa4w4nU/32fEHR2ZyBAc/aCru1lq+VdId6w8XW/I/392WMMLZp
	 bmy/2kcJzgeJNlsXlH+U4zxb1Usw2E7goGo2r04jkp1Qy5kO1C9g2S8fqvdceATfLsTBi
	 Ol/diXhT6ZygPfhGuqCgXaoJLLSdKgHI0fmuE0LjgSvArHRR1ejBnC91j9QLRYlEtwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=fxBZNaNEhFXKx7PA8onJpzNHnzFkNra8iVz+YcVU89A=;
	b=dk/s8SttDSosANdG9F8RSxlc7EfKNqhnWIAf8BMgHD7M5w5s69SZxj2u5w0RS2+fhhR6
	 +nyKIu7VwRrUtA9ozTs+4uKP3FUTFmYNwhkeCvfWmLllUhpScvWqqyxQ3pNsfgc1yXKUt
	 AojT/BNm3YMZwMNGJ7qjE5gjFvvX9GQXvdAdMeTcFHXqiZUiHdoKtFb090NZerSZu68cn
	 DDdqK3tl83DZcEbhZy3rZ4t6gGilZXiLWLqT8gvHGg/FnsTrjvX5sJHGUu0sU0e6RONnF
	 u/oPF5jpZQ7yoxl2EyAFTkrxRHOUkxkr2wUu5agCuLve20C0EDBcfPL4SWgruhIft8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEQAWMKS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEC4606A683
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 22:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AEC4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEQAWMKS
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5a82078eb6so226936166b.2
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 14:06:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798668412; cv=none;
        d=google.com; s=arc-20260327;
        b=ZzlsolIUL/k5vEbUgNXO7Hfw7sLNpqzlL6K4RxZL0KrUeHWocT2RDOrt4MhWERmAbt
         iEkgnGThHDzu5jFFpa759XdiEj5Vx4trjt8pTTyYCeOfbMdp5E6YKDXudm60+WsVlxR1
         W4bmK+Bd2jE4no2Oh5QoewfaybgGVhrs/TNkzedVXEeoeK8ohKqFLx+mHsGIjJ95Pveb
         ziJIjhcWfrFDbPKt6N+kGdtYpSNQFgkwC/lzQh5i2VWCrenPcKZhz2MprUeDBr5IuyZL
         1qYsmHs4TX0fmederWXqFV3UfAzM2S4YWEyt7BtM/mZw8MJv+lyF/1q9zmDZyOgQGswY
         QSow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fxBZNaNEhFXKx7PA8onJpzNHnzFkNra8iVz+YcVU89A=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=E8yOy1cUbM3Wb4ibrxlUzjtsNqjQgei4sWLtaO65hFOD58R7IzUuNM66c06CJfJ8gW
         kKU04cYc+vE10w+CZUXFyFk+GwPXBVCCpLkzUHM63ScfKAee1XQBxrKpXYfUaz4y9u74
         bnQp+uXpbXMu/6MofhH3ALAghVDmgrUWwu6oxcrvtB9YQ0Lb1n3xg8onZWX7BW4EG1gM
         4kHO9Wr0MfDASweOIxxDVbT99ssR/RT1CDO0AAOs1lHsMdbP4u0KrLwNQECgerjHm64i
         l5uPxfnFM7T8sOdka3tMjIfuE7/pkvFFL7O1d/D1469GdaL1BARFQcqJfWfFIOObDuQo
         55sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668412; x=1799273212; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fxBZNaNEhFXKx7PA8onJpzNHnzFkNra8iVz+YcVU89A=;
        b=IEQAWMKS90fcm1IgiTOPS93V+54mW/hdKJpX36kI8wP6zJtpOSxf0GGeHmNujLhiPT
         32gbmwyIhsD5j13oeAK+khLV9SW+BKIUr28CaLA0QLdmJIdIXoDl9wxfE6WnyyfB/RTL
         VaAToDSdaTTt8SU5W77kekNbkdBmWABmNSR6ZzOFEq/z0b0Ufhd+r1mOTkWjAZyL+IUT
         X0IeHB25G3F1xbKfrw14iOab+uMFLLFa7DrjptKiZ2NPGu8O4pbkGHM9k7+bki6QLFQA
         hh8q1QcUvDrY+C6144nXuPyLdTjgGKrf6O5bxwyYlxGefPE8/2MIJGvqaVrU1nM9ftFz
         QJdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668412; x=1799273212;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fxBZNaNEhFXKx7PA8onJpzNHnzFkNra8iVz+YcVU89A=;
        b=Ep5LhspxJhYuWAmVk4De37eD2GmfoCG3ZLT/Gvafft4oxhIybEB7xmhExGK4SFzbB2
         mnax0YtuqmcqLXewXVR0WQ5ZIF1ZiH9UDP1accHjMA3zna4YpwfIQcwlQbHN71Ix0iMo
         Hipsc17X3PRSqFwo7PsOVoBtSkeKeBcocgcbMLh6xPmDPMuAS0/UM0ln1G8y9zj2wyxL
         uvBpCyzzcD7RfizQtonNZ1bXG2pwaapQeMjsrQkR5IFbvOHj7pjKvhcgAkT73raunyMl
         czDaPDiNoO+JPL7mGxSw2O4BmMd7jm5nfXbszfg2on+F4WLlBBtapl2P9Uk0cEmP0Zs2
         4YYg==
X-Gm-Message-State: AB4q+uF8gyvaPi5fWpKxKPpMPILG8kUxTLq/qCgVrfM74S1uA8KO0v7o
	vdo9avMa+VE6wPm38Eae7mv0dpKJwKIabKNKZwEKsPFZRRKSH2DZ/zcM4nhkkOMyWwp7DHN/F+P
	s6Vr3W0/7YVu+B0QeDYggxhYWKctYLZw=
X-Gm-Gg: AZFdTZdAYc0PluAmkAJe2gqiz51bqgX+zGFChPLRgBuiVvOYg8xgqgXo53RM1J5Jn5Z
	eBYcMI+sJcCbyQD8qWv9ju6+TvpZME/09TbbDX6X+SP1bwSk+mUG+w9t6VCW1On0fFoWB+CMwDO
	EeUTSJsxfst3jtXl7BbRh7IzB7FQILmdri8WgjvDBz1H+BtaCiRGiSIBDsI1UUcFpuIAE7QPRBx
	QzDDWd4j3FRHdLbra9l01Fdr33L13Hl9LTa5shzIiY4ZbkZiq3hRdkvQwgzjyRwZXr6ra3uK1ia
	VceXk9+eM45EbVTbVD1EKRlie4kUQOzOkSLj8oo+S+2gqCBz/Fu4MwhTJpDmfb9N6dD8hBjZFw5
	izEYTlMu8drYvLh/EgqiUtAnYbY+oeFxFfk0SIkjglZaCZIxucrGQs5Ba3w==
X-Received: by 2002:a17:907:60d0:b0:c59:1ffd:98a3 with SMTP id
 a640c23a62f3a-c59ea9393bamr1681411566b.46.1798668411455; Wed, 30 Dec 2026
 14:06:51 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-0-cf9b6eb8bce1@gmail.com>
 <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-3-cf9b6eb8bce1@gmail.com> <sashiko-outbox-293338@kernel.org>
In-Reply-To: <sashiko-outbox-293338@kernel.org>
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Wed, 30 Dec 2026 17:06:39 -0500
X-Gm-Features: Aa3M54rgpmkxGpHtfSiUjWDTS6dL7Tsf5bPLuceWtIlj89jGMXusKqDs08vBvGg
Message-ID: <CAJZwKkg8FzKY3Ha+49qc+b1gGpm-y_320MzogZB9x2L8ThCqyQ@mail.gmail.com>
Subject: Re: [PATCH bpf 3/3] selftests/bpf: Test that kfuncs writing to an skb
 dynptr unclone the skb
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can this bpf_unclone_prologue() __xlated() block be factored into a
> file-local macro?

Fair point. The block is copied from kfunc_packet_write() in the same
file. I can put it in a macro and use it for all five tests in the next
version, if one is needed.

Thanks,
Nicholas
