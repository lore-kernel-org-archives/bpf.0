Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062899;
	b=ijcNKDWA25P1UJg3l8veskUfmzNmvT8PVphB70yDcVK6kzvzO509TVZBqUeovDXx6FUg
	 vz/I7zT9S5J/+mJfE2YU+yA+RVOOLPefCvoOXtfPjDJmisBZtvIvavegXFFdHVe+v/1Xp
	 5HRUOzfxokftAo3xRU81xVtInx83jMAxU5s/TRSuI3gJtCBg0LB11QaO/USTQm6Q2d5fc
	 jt+CbRNjkMkRjsaGubcDQFBbzNzjcHClk9EbGMNUYF2ciWf4vBhA6cmoNdNVlgbmF7soj
	 evlxI8Qox5E0PAsHUMqX1a8GAkmTyShE0lNysbRu+eVlcDRHZAyzaxuSq134eEnSoUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=jHY5wr6pIiV3j20NbvIltheOsNYNbyOtrfkvgajPjwY=;
	b=2aoVrY6h+EEaT8C2aVGThx8ofxbblHxrX6GtnXVVi2pTemr2yajm+uxqCWqu6CErr92R
	 4kZUA/ySXXIw+uoQIezYhcYXDVqMargYhJkor5T7YcvdQ09AppBTTth7kcimYQrwoaehx
	 8OgbjS/4peIGjPQVPY6qWQ7PuP44cRpDjkO2EFJaAQiMJMvySVIeyllAyHoJMru5Uivm9
	 A10LejO04jZKaurTugDzlv7qU1XuiRHa5EfbD9QnGK6r29+wT26lhVQezbkhyke+7LBqc
	 pAASOAM4lNkUxYXBbqZ+08QbhC3BZ99rUpG4BkUNn9MOoDOr/6IW+oMLc8ZbabE2rrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKMz5G2M;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18372606A325
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 18:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18372606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LKMz5G2M
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so24798a91.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 10:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062898; x=1796667698; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jHY5wr6pIiV3j20NbvIltheOsNYNbyOtrfkvgajPjwY=;
        b=LKMz5G2MY257C65PKGohktQrO2fLRef6XYF3ijk8LDkvq0L8w15jL5XK2+F7B5NfH2
         lvWYcp8d2IITHRt06fyxb30eji0rO1jiplxccYHUTxBVOV/tevS8DM6W/vT2QpIogQuh
         fO/4wPoJG1nkK2/08pU91euY9sEDfijly+VLfBfO3RFsl/tHN5xkuCpFKVViOM3/10Ki
         asuTWnbZmf5pmolyTR6deE8a3pQSpEpjqAwilD/XD+VxUViMkHKbJEUs1iUkoJl6/x60
         uln7xCPKOjvenVmo5uPhC3eT0yZpC/TheVq9OAwVVHd9KXceEXkyeYRhRfmVqi7QuY5v
         RGxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062898; x=1796667698;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHY5wr6pIiV3j20NbvIltheOsNYNbyOtrfkvgajPjwY=;
        b=IpQWUQr4c7RD6LGvMtyqrl6+rDQFw5bfAYfMXAHaUr7WGwDY++YlTlI6V7RoKs+Tro
         ClqhSctI76kheprmSS96bLIE3PkehtkIubxH0n/5AQ3FKSKkG2MFPOb/1THpsxOQrL01
         Fj28YN1segPiQPBzEuzJFaQ4Z8/O2Th+loMx9uj+jX6EDdEnhlIB1Xh1yMNObK6niiYF
         0hG/xAA+mWQXQ7WVgIDQpVfKB1/cVcuqal0FtRPzRnfI36FV2wfDAGjC446lcI4OXtkZ
         RKFV49Ndwap+VmsRmL3WPz5c9679YmI3ToElLdDj9yQvOgMo6rlvwGi53dOOBSl8ylLy
         bSZg==
X-Forwarded-Encrypted: i=1; AL+hErG/v1CDFuQZEFvCbyE6z4bGt6jYHT3XqMTYuoQ6WNum7LvmrzqJqAc+gj/cottCsVD4T/Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KCMA5VnFwIQFjhzg1FSNt9sr0kmIS7rPKBWwu3h99SIQtvvd7
	mLmZWT98JqUFi5BgKS4EmLvFI7dUubxwYF12xjaSx63w9uLLRRvWP41e
X-Gm-Gg: AZFdTZfJ6uXtUzN9bMKMqmWD23/p6Piday/j57D/tA+IHhqu0AODwGKaDiMi/trCsdi
	qUd02FeX3/He025RcWKk+N+IR4B0/G7wlIUH2CCOxuMuC1mazt8oDfYTZ9nU57XR0snxZH/+n4g
	EsjSk3JjEgoMfZ+xtEKkw4HYI0ZUx8Zq8OGN+o9wrA/qex+KUAVeUYJpPIcBZMiG9TTFGSap88x
	yG6ns5oNgj7DqOhyAPXIFG5o2gSV9ixHFKtesRoMzErp1bqvsBeRqLbfHdUTc55qKK1DgLHqesR
	83cMYjcpO/4dP/DHS8nJD2uSIoSY8NHfz5PJR1vht2D7SPxcpdcPvmBuEzfOkDuM/+KWPjz66ld
	ZjXDcOogwcGeG9zljrr/ys0UshGkZ6UcbLB6sxzO13fZqnnzHRlBNIxg6CGusqTAIXvPBgWl7h3
	keuu72+6MXymDzOeDOKhNfLb3aJAq2LWRImZ3eMzAWi1pdi5B65atWfCNSv4HHfRx0QpQTWpQ19
	IdXNjQO9yWx6xkfQXg8cKimIkw+LFAOvI0E33ot8zj+193JG3q8P/TRKIN4+2xUtiBXFRpVdNCZ
	gvgKDONxh6woYpGru7C1NaRiGZMgZWNso8zedGqvvehDzAP750yyeXmCT3jCjrY69On7tIsbAtw
	vzrzCFsmYgKOhcYo8z7MYo4XF4ju0SaR7UA==
X-Received: by 2002:a17:90b:3cc7:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b41c93cdc8mr24055429a91.32.1796062897780;
        Mon, 30 Nov 2026 10:21:37 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm54405238a91.2.2026.11.30.10.21.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 10:21:37 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 18:21:36 +0000
Message-Id: <DN8R5S3LNSEC.3PYC9L01LXHW9@gmail.com>
To: "Mahe Tardy" <mahe.tardy@gmail.com>, "Sid Nayyar" <sidnayyar@google.com>
Cc: "Anton Protopopov" <aspsk2@gmail.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Daniel Borkmann" <daniel@iogearbox.net>, "John
 Fastabend" <john.fastabend@gmail.com>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Quentin Monnet" <qmo@kernel.org>,
 "Shuah Khan" <shuah@kernel.org>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 "Giuliano Procida" <gprocida@google.com>, "Neill Kapron"
 <nkapron@google.com>, =?utf-8?q?Thi=C3=A9baud_Weksteen?=
 <tweek@google.com>, "Maxime Ripard" <mripard@kernel.org>
Subject: Re: [PATCH RFC bpf-next 0/7] bpf: Support struct_ops in light
 skeletons
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
X-Mailer: aerc 0.20.1-355-gf870624f6c37
References: <20261106-lskel-struct-ops-v1-0-a4486ffc79cb@google.com>
 <f5a22a46-0fd8-4739-bf11-a20e0b3a443b@linux.dev>
 <DMR088J2OR6L.9TOD4IDBHTZ8@gmail.com>
 <CAGn_ityW5Z+JEcTL9wKnQOgLXhjXxC357Q=h95AgR9xP+pcmjA@mail.gmail.com>
 <CA+OvW8ZADPDZJYURT+a2kwvWcsgdJvzP5Q9sJuvXnnL2kgZ2dQ@mail.gmail.com>
 <aw29CkSnTXrly6az@gmail.com>
In-Reply-To: <aw29CkSnTXrly6az@gmail.com>

On Mon Nov 30, 2026 at 6:14 PM UTC, Mahe Tardy wrote:
>
> Hey Sid, I'm working with Anton and we are interested into merging this
> to have this for 7.5 eventually. We've been following this and since
> it's been something like 20 days, would that help if we re-send this
> patch set with Alexei's proposal. Thanks!

Pls send it asap, since I was about to do it myself as well.

