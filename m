Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053264;
	b=QhBGc0cuCYzAOq2iIJa5dKANs5ufI+MLrwK04g9z/iqiIUDaZ9hgYdHBF3cB3LPDXoaD
	 CfVGAEiYM87XtxPAFjhiPmv39tc0XKIOoKdCl6lDV3TakgaCIAswr2eY6DuP2TF1fe6/x
	 XvBp7jyMJcOMm/VQvaYlnicBXhl1Fe4tvMCbNp0DVjRQuCBUy59ddOh3Wdq9yJfbfyJd1
	 SGcJ4fRqCREwTgTQu+sAQeIC7d8+YpHZAUel+hHvbo6x8+7BJVuZ0bhtzOVvB4wCou2hT
	 Sx1XIL1XTcsJC7zvBj6ZF2SJZc+iE84+d0+RB+UBOqJIl04Jour04lbGw52TKoEOnMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
	b=3Zec8k31PSg15GB+elr1cit8UobHXOp86l2wqmc8y2XrLhJsKpUggOyEPJS3q1W4tsZl
	 TX3mnwrjcDCq1ghoMqhLa7sMymi0RRZch3ivHRVlTa1z4D31WRn5ieY5qOotHNLfvPnrz
	 7bexMtXxwnnDy+Cejl43ZaZfbOvPqtuwVsq861l5io1hbKIIsV8+W7bFqcW0i59+7y3v9
	 XCPbFismPrNywofcyfKDYpst9PPPRyMIrlQW1v4OLpcqMOTFPpnPJyAqfVY0ODTAvwpzj
	 fUWWzQguLlfnkCkCP04nMF0l2pMFJbhubZVF+A22r4J+rgNuLJ0Et/6S6Di/Br3oHSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F279606A32E
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 05:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F279606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-990703f817fso921617241.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 21:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797053263; x=1797658063; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=Bb9oEZCzCeeGW4clIevc/mUBb+0HgnQDzj9t3EwtLqM73vpohP2LJcetCp91n+1BXi
         7hMhXzCy4TKmhW38YzIHGUMmfXRO70HBbe/clHA8Dt7bKD3upay9oNO9NVvJbA2ikwX6
         OLv1N3inJS8bE02c1GUihBfJhjnEuaNuJXR8nrZ2KPzRIbK/kUuEhpqxA+mOZNZrTYpJ
         Kei2V0hGq5rujpsdSZOj82JrpBtOAfofy5zmFXLoVPTEpykDGCxUKjc1xmyBB8mmuPX/
         UcfhG2mZZQcssiKCg0pW1foV9RkKxCsuhMcw0XoeFfLiMze1javIsl0pXI4ThLUlEnIc
         w1tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053263; x=1797658063;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=2WcdpKAyrLmI/N5CeV86TUs8f8uDIv8BMvgGaQV0U2ErqfZpVVfqNUkpXx7cuiTP4U
         1+VSdwZbKrbOg72r5jhF11SJJrouyESx99RF48ni0cExbxgYmhAzHOm1Rdacv+Qk6RV5
         1hJOuKSC6gBPseBK5lJqAcwomRH4zmdMUyR7IVbU/buEm/klsfpVof+rc2Kg4ZaidEPR
         ZnRQnt4LT6Uszwen7qKJ91AoN+E32d0SvKPRP3oKwA9jVmUbLBwyxFor+q6A6c6NJMfx
         whIB2cSZ1a0ZXmQF6lOOsZPfIfy+f8LPuH+z5vptzWDVfFWKulszMzPpMPqbyhOjxfEI
         SIhg==
X-Gm-Message-State: AB4q+uHwYgpIT+ipvyM1KVAZskAPoRcrYuCd9zGBI0XeHlEb2MxHDgRH
	PLJlohj6NJf1jOk4SZRf7f93zOdkS4B1s5pZl2SjsTLdCT2x2VwUCOPrOm6/cg==
X-Gm-Gg: AZFdTZdsH/pUWpECetSB4fHkG/QilVnbc5x1iAOdlYXxPuIj85Ls8ULYzeYdaL9t+Wh
	VMth2syrWL6Lvh0P0K5NCqZlFnu5GuHcqzXuv2j5WAXmi3MOqTEsF6wG2qIQ4uEdRZ3IYVfiZcX
	Xn9+5i83g8a+cylpOgXpQtUHZ7FnTybzHlgDIin8U7zWLctaNDfA0MVBzaqdzYjNI7vuEB3EdcB
	eitA3X38EMpHle8iGQhxxypPQ8MqR67xxUafA6tblZwV7tTyCG6CEhQuWdHq6SHs2Tlb8pUvcs3
	pc2fAZZLqQxUCcxw3fJYZzl3TveOloLtKU4IpoaHKeeDotCL6AIXDGRvkvb+8EbgXsJ5Kqd7I0D
	7WyM5jDwzvH1RexrbPBUEbNJtCXjxjDHYOinckHI47Z9V1VoQfGGuSDDyDokuPk1WycYlptlp5s
	T9CgXDnjWutpWkOrU61MKdi+eOeJmdUXNZKhdEbdSMNnJ4QOnBqD4ZF9d2/I8e/r9YNcwDXpCnt
	cx012HwhOOcxb2B7kKbL36SmuUYzsMqaSGIUziJ+2KwfyHvz1KceuHGLCGVV7iq7u2K/w4uer7M
	NGh3Dt3DUo7L/20SZEjf6wdDiXNiozddKgpawb9c3YqaqHTUdqkbbQMRuKe48mfCJ0jxnP1XwTR
	4L+NXG3lCvV4aeCwyulNK5YViM8AcJ/wRMA==
X-Received: by 2002:a05:6102:c13:b0:7cc:2712:caf2 with SMTP id ada2fe7eead31-7db8e17bc10mr88975137.23.1797053262967;
        Fri, 11 Dec 2026 21:27:42 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72d5b1adsm1837449137.4.2026.12.11.21.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:27:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 21:27:39 -0800
Message-Id: <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-debuggers@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kbuild@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-modules@vger.kernel.org>, "Aaron
 Tomlin" <atomlin@atomlin.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Daniel Gomez"
 <da.gomez@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen" <samitolvanen@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Tony Ambardar" <tony.ambardar@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
In-Reply-To: <875wwz4oxu.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com>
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

On Fri, Dec 11, 2026 at 11:06 AM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> This was my approach last year. At the time, the concensus[1]
> seemed to be that adding global variables to the core BTF would
> be too large for some consumers, and the extra ".ko" approach was
> brought up to solve that.

> If the concensus has shifted, and we think it belongs in core (with the
> option for embedded use cases, e.g. Openwrt, to disable), then I'm even
> happier with that. (Ccing Tony from that discussion since he had chimed
> in regarding Openwrt).

I'd go with base btf.
keep the kconfig default n. Then nothing changes for Openwrt.
