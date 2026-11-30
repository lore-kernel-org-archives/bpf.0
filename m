Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000449;
	b=jsIRbU54pmQtSbS6QZubGCraa9A0wXVJczng8+ciKRGVwQLepDYgkbliO1XxuczN0MMb
	 jT+uYN5lkkolTn+mPT4y57iFBWDL5za2GTI0QhfLlQsOn6+DdCgJLJggl55qwnN9OZmUX
	 SQUs+192PnhHqnMsjo/49BCNshG47o86ZabDM3M3iY5V9vj63duURTUU/Z16o03ZzUnCx
	 IMevWQQbVJFJPY/b/ZrM9E8gTeFAM1pv1GbA8FIHX1uSJGvzn7q2VY/Q5jc4UrAMVPtAZ
	 fY4QA9XbdSM9suyuEbA0dic5lVAA9y+96BtGeRp5aDPCpjlNfco2DAB+yYZsoEeRBYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=38cFzPvUMxtA7zizxQN7BCoRdpGhhcuH9gArMlGzi7s=;
	b=WIHThFMSLmOX8ySKKKwY2TJm5ssPXXG0tEKZKzubG16A/nV+5EveOxtEo3TnQ+CwIyLN
	 9b4NQO7E/0V2Ww85NEXYKbgIx9bHtQn826Rqjbc3LmWo16NJgcAznAAjsA/zPegqiF35c
	 VX3p31fTvfQdMhs4KeViwf1yYvSUd6ht87+rGJiDke5ChsKuf5FSWKqjevU1G400oabSj
	 HHgGfX8/YqjlSCxAs/itIbPVHKqUgFojvwKqPDDfa77RgRxBtlrulE6kH7GjaZvauG3QS
	 bnLhz5e/NRcTf265p7aq4N/ArQEUSApqF289iLBOF7HDKuIUFAvn6japEAtXkoHwEzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNaj3oiK;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9997606A327
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 01:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9997606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jNaj3oiK
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f02f04a426so77403595ad.1
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 17:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796000448; x=1796605248; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=38cFzPvUMxtA7zizxQN7BCoRdpGhhcuH9gArMlGzi7s=;
        b=jNaj3oiKhpk2nIatVvu8gpIwv0A6yLyAXzT444ESCHLy0w+E/3pEnnnIJ+OSRE3DMi
         fgX1N1r8vSnvJk4qn2TXoSsiSppZ7PuEkGnK0UtPAnfZYhAgx8cXhtiteOMjbpR5+CP3
         IEp37EQcP1oAz9wvzkiLL/NfWekv26GKFzI6a/mDOzGp9JSdi6Xwen0s6gZQiN8M32cC
         lWFTtCRQyYkh6iuCbPcmErS1nG59pJsiumTfN1kCiJKNUDEZA0Yd2TShuALUDjwxdAD/
         OoB4FN9LIouhsvwilwZniHvjKKbCfWctjVklqPlmXssirt/5GApIVUwldkhDJrWTWYdv
         kfsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796000448; x=1796605248;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=38cFzPvUMxtA7zizxQN7BCoRdpGhhcuH9gArMlGzi7s=;
        b=vecqVqd6yFlaEm4hx2lvBGPcg06Ir+p2yeAHF2LmWrD+XzCBzaI169RPqMpULd6QzI
         fIn26xX4anAeDP5PgWo169yM1/iF6O0v+Hml/oY53Z34bl8tzDLsVNu0H71edZGDO9rr
         qr1PPkszhL59f4ayBnOckhmmARIxhPlQo9bHQQCu3yc3NChfIKAk3SDT+JUeY/1PiFpD
         n1Lfh7nxjch36NeFKhLwsgeEUcBD7N/obUx1sHK0jSp0vvgMpyiqYsXe1On5Wo9F4r4p
         qRbaOK7faNecLxRnLFgmpJY9xEQNbC20qjw+xBnxpJTLyXSycsY4G+SMnKNb3m7TaxGH
         19yA==
X-Forwarded-Encrypted: i=1; AL+hErHae2rMRCM4iMxGrHlyrDe6/dTVdI+adiBCLQcFVs6CubEBBs5+GhfcUWaKP32CChnuD4g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DQZEkUWeuP0Ffh791O6lVWX9vKmkR3fcWL+DeN9lBeySRNGpq
	u0jrcLNSdcxdXqNr0y3t/pKTedcXdkjnq0N36KCvAIcUVdPfPu208Grc
X-Gm-Gg: AZFdTZeQ5ROil7PI7Qhc2chdtHYgqJVfzssAu+XIBJVfF1tHxWIKWTY6UOeE/5gSJEB
	Ko+eUyt5+GYBx2K/+MfTAmjBH31+M2/tRk4CMBqvT6IpXWnSTy/kc4CRIevhGfxUxQhPVYc11GD
	UrNZ0Qm1bCGnbPkQJ/JXZqLM2+ldRUpsv909agg7UNj7BdwA27T4e137woS1P6JZ+i6ur0S8TQi
	tynbSO6JQwnUC9N/HwTJ05XkSA4XTUYflDe1T3CpumBhAbqBxQK1HGw2GeTf6EbGBDj1ZZeO+1u
	g/z47e7bXpDVnsg14yzSQdBQfitzT2j45tr8eogvzAigSelXdTaMNbXIBKjzrN94WTDkqlh9mL+
	KcOSb7ujZjIehxAdt+TlFI5rN7wQhSureyhisbvSbS+NdOZDD3JzssGfI8EEJ02oQpIMngJ6N3G
	f00oodfbpLMAI7Jw/I9mvqMVrgsJuTqo6BNW3MKnYKFIoM576TGBUN898htef84o8LPkMWOEvDR
	xmEER5M2JElqI0mJRzGcwLSjAAQMqJHIegvGdvk7Aa8x33/ewcNgaKcG9HsiAUXumsKADeQZ4oz
	CkT7gatd35PohZNBeVJmg3F540zU1GGm/+VNZX8NdK7lDRbSU1af3S9VVpyZwYWI8+27YdYFUQP
	PaAglAOLjvcowLAr4daCiV5WWgETJ6iYhtjE=
X-Received: by 2002:a17:903:1745:b0:2f0:5b55:edf3 with SMTP id d9443c01a7336-2f05b55ee4bmr302842025ad.32.1796000447842;
        Sun, 29 Nov 2026 17:00:47 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1207f1sm155588925ad.64.2026.11.29.17.00.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 17:00:47 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 01:00:46 +0000
Message-Id: <DN850V177P5S.2F41971NJXQTD@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Richard Cochran" <richardcochran@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, "Nicolas Schichan"
 <nschichan@freebox.fr>, <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3] bpf, arm32: build constants inline instead
 of using a literal pool
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ramin Moussavi" <ramin.moussavi@yacoub.de>, "Russell King"
 <linux@armlinux.org.uk>, "Puranjay Mohan" <puranjay@kernel.org>
In-Reply-To: <20261129232844.2693843-1-ramin.moussavi@yacoub.de>
References: <20261122195600.2573516-1-ramin.moussavi@yacoub.de> <20261129232844.2693843-1-ramin.moussavi@yacoub.de>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Nov 29, 2026 at 03:28 PM Ramin Moussavi <ramin.moussavi@yacoub.de> wrote:
> Ping.  v3 has been sitting in patchwork since Nov 22 with no reply, and
> it still applies cleanly to bpf-next/master (fcd1857c35eb).

Applied to bpf-next,
but let me ask why do you care about arm32?
You didn't test it on real HW. Only on qemu.
Why bother touching a mostly dead architecture?

