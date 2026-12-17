Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.230.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531434;
	b=0V1E6KrMjRfPI4eAm4btZQoZMufcSDuO4GdZrafuJAADCNggOt7kUBHbwu/Q70EEjy7g
	 oYuhdYuV9R4Sv1Nv1R41R4ue05ltYcmjqra8CNNKJOessiKNDlrN8bj+bc/n3hr1n8P3Z
	 AOKfyfi7evj77EJmcV9Kf+uRJS14TERzOetJEFpQgHNSQznD+kb2YMMkQtA2AA3ZgWjBK
	 +gBT3/AlnFtKYAeBMvJX/OUmqq6JQckNKZe4DrL35AYrVHQxt4IPiGn0tnLJpee4ESgfd
	 5LK7I8cK+hs4r5KvNPpRPEJNjrVsGKNtc0brNa+I2FI5M9fV2NQyNOjl0S0wzxXN1Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=B84AMZPzFPzSvCvD46YtNdrme0FVBtkO8GXdqKgACXY=;
	b=KdZcGRAVLz+Z4xRsmW+a/PoJ7mKTmMv899ozlMksCr63oU5Ty50WLBhFsW4nz1kU3Eqg
	 o++UKKDfD/qKpXDXKClFgymhBFPTbqOsDFTaeicJ/xVJNJuDmx+MdwNiA5KMa8ymfaQzj
	 KzKf5BS1adoOqH4MjXTiWMA+cRSmR3LeP5Ymft2QTKbCBqdZrjSnnFm9WpTw1K63Hl2f9
	 9ghAkdV6Px+ewGxEQJzkPlFDX7EvNRajhFE0nnlD2KRde0PDAAvMozJBbAKeTUAqFQ7uZ
	 HfP1fTZZDREIFb85HpnVHgjr5SZvmubaQmaIjjTq0MSXaaRxgh6Q6BLczqWENBaQZ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9Y7cKiU;
	arc=none smtp.remote-ip=74.125.230.194
Received: from mail-qk2-f2.google.com (mail-qk2-f2.google.com [74.125.230.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C92606A323
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C92606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9Y7cKiU
Received: by mail-qk2-f2.google.com with SMTP id d75a77b69052e-55dca649a63so5507841cf.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531433; x=1798136233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B84AMZPzFPzSvCvD46YtNdrme0FVBtkO8GXdqKgACXY=;
        b=n9Y7cKiU/VfQvLJnck8PlAoH8h6K00Pmo/Nph8T88SvkF8Pc/dEKFeqEWROx2tkS1R
         xpJSTdwM8X6q2YOxWKRwuxB1ZBLcY/LJ45/z9Yv1kXUlYmVeeC1ONrI9/OI4YC965GrQ
         FWSGpva0QIrzOr3hGi7ol5THuofyUp0pEmqHUygEgoJxEtZuyqYDz5GkeuxY78SZASL5
         ARIjTwsk6yiN9bF+HSQc13ChIimTsY+hoBikVnsYFAcdZjfu3W6gAkXYs+ASB32A+1uf
         LjvRI2JsgdtNdzkS6gulvE+WLawRpCw4PAVPG9JQqWfOh6GpRYUnTdaepDmfYqrXZ7jD
         AB/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531433; x=1798136233;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B84AMZPzFPzSvCvD46YtNdrme0FVBtkO8GXdqKgACXY=;
        b=GuZXO7dRvScGtho5LttxuO269VeCbPkXWjxNtcOLRRZuz1ZP/aUCFTcFer77b/3IfO
         vhM0nwejZTqXz+45rleO0nWtUZqEPfLxagkUloK99jfPAVDwAajs9c+SKO1WgOIjc7T7
         yLjXQGUNqQqbpWu80isuTSs4mqBgAbj2ghxbO/lGVDsiIS8azxaDjpsRSELWog9HTLut
         4mHtxyOn5zdmFFhtSm8/bWx5tf2UVcpDbczCHgcRszG0XJSsuvzGeA8jUvO2XePtPsOV
         +C4dgbgC4LMN9FuyHmEwyfYC4nylX2ugQ4rB7+KfW0mMhgmxQpAhVxENDcxUovp/gFJE
         xj0g==
X-Gm-Message-State: AB4q+uGj8SljfalcIE2oFx3taWkzOMOu7kMt1u+HxXow6zAF7qE+hlVs
	qGJqEsSHXHhaeSU5WcZxdoGk8h0dabHqtoP1edv0H1fChn1ySMWYoWnEPrOAraItzw8=
X-Gm-Gg: AZFdTZcmUECuAr9478MXT+ok7dBaare+by6FBoJVoXrO7L1DmgMg6snaZvnlt4ja/YJ
	DNY0fDlsy4CvQl6cAebpflFr2N3sP/ZTcOgukT5x/KE+lkMnyG7IG3tAHVU69UCTLs0uGnbQpni
	ggaeCO82qTQUKgxQDK9omW6Er94ETjJXVfq3OBFdkvMOoGYwgkUAsymv1CdOfeQc372Xr59b3cW
	1Y8F1h2r3GJjgwgiu051joS0Hkb1jKpx99jEk+QMFE5dDXKGOukBaNU3ykshpZxa7KQUzg/eb9+
	b7jVYYCIjAthqnr8lqMW0PbypT6SgEOuWwbsRGkmw8NFlr6NMFZBwNxEQ9tt6x/FyS55kdonnjp
	LvqmQPnpQkmmw6DSo6LKS8FKvREzsVFL/qcoeMw8Rj2hNAEpTqXjjKFdc3oHxdPNBFBaBdrBbo1
	jw6YXUqOyWbQt7CdmwIMinHfZbUG70sbAjljbNdXtJTpukPFnZFb+haR9dVAWyNcm/QSjwQRwWP
	U58l+R0gC/zDGWX6XPV8p448S0oU0keVFOT23ilMwvlggx9fzp9igOo4JSHoQnvFcvwtUCs86EY
	DLrDyqKtp4XzIJ5OcHQOb+B33ZAJnjdhNnJjiIL63ejhRNHslDZ5i7vYTD3o3r0ObjeuhXjgLyv
	70H0uIC4EeCBmt3LVhH+bDN5CRhoRNee9WbBO2Nsch7TRdAaj//NF+sjM+Q==
X-Received: by 2002:a05:622a:4013:b0:55d:3254:6253 with SMTP id d75a77b69052e-56050aa5e35mr39643831cf.42.1797531433235;
        Thu, 17 Dec 2026 10:17:13 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:11::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b170dsm50458601cf.18.2026.12.17.10.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:12 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org,
	ast@kernel.org,
	andrii@kernel.org,
	daniel@iogearbox.net,
	eddyz87@gmail.com,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	kkd@meta.com,
	kernel-team@meta.com,
	martin.lau@kernel.org,
	yonghong.song@linux.dev,
	mason@kernel.org
Subject: Re: [PATCH bpf-next v1 26/36] bpf: Cancel the program on a fault in a typed arena object
Date: Thu, 17 Dec 2026 19:17:12 +0100
Message-ID: <20261217181711.4065116-2-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <28ea3e70f2005e645c474871d465c1497f9bac36270fbf38aea9c8630de4e3f1@mail.kernel.org>
References: <834bd009a69d28ed69a49fbc0de8064242d08079.1797527075.git.memxor@gmail.com> <28ea3e70f2005e645c474871d465c1497f9bac36270fbf38aea9c8630de4e3f1@mail.kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu Dec 17, 2026 at 7:03 PM CET, bot+bpf-ci wrote:
> [...]
> Could the comment name the three emitters that accept -1, or could
> emit_st_index() and emit_atomic_rmw_index() get the same fallback?  A later
> caller that follows the comment and passes -1 to either of them would feed
> 0xFFFFFFFF to add_3mod()/emit_insn_suffix_SIB() and encode a bad address.

The comment is wrong as written. In v2 it says that only the emitters
whose index_reg is an int take -1, and that do_jit() calls emit_st() and
emit_atomic_rmw() for the other typed accesses.

> [...]
