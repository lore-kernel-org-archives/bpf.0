Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391146;
	b=vjbJLyrg+BUzt4odXjHOeNAG+7cgnI9AygXx+C0zXBDC5kgEAsZ5I7p4eDKzfZgN7f0Z
	 BV2ETn/F5bQ3XPf2Sz9N68zozKHCwR2HY5gSdGYxxQqouYIFMUPfdXg2CkysFr1TVo34n
	 UNYy/x1/B3B8oomA4EJziM7hpEsKHfGHKPf6CPfBENZ42SycvEjIAmQGfPCeKiCrIw6O8
	 eIHDTFMkV/Xue+dQlkbaFa6betrOMFRpJZG7AeL3qFMac7h4H7Rt/GH6cNYjPY7dflHQN
	 qwqR2ShRWbZprni518HWhNDlBz4R6OXngu0gQeF8RE+rvUz/odx8QKKjylXsCvMks3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=m5mQpjdfowwlXMy/+20lLPArYzSpbJnY47ituRJmRSc=;
	b=2HtDaw0cPjJshgggopEhfHSvDajNfefzVAw+Y2vRYjxaUkF2MSf5F0YqYQzYg7KHmIq2
	 OSjAphFM83VVCX0F8pSkGAt7rFKk2iCEfYMpGXHwnamqNN/6AoLXwYx41w555dP7tdh6e
	 XFwT72/D/wmrXWS/e8wdgV95/su9jOsy4fYHenbR0qjGOZDj7IKUmICExlxSVkIawD7Z1
	 4Rz0dDTTogd0J2wklC9kx9pFSzn0hFNdUtoEq2jzA2vseKYFCp2UMWhif3WZvenYyy/0W
	 5hyYTfZ8lKjS9/FcZbHzOtmnSLnvKn6JTgIY53X6+LeQSwc8iDyKxxpU1Wq9IVC17qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JLrOUEu1;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E51606A31A
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 17:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JLrOUEu1
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efb90d8790so2924820f8f.0
        for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 09:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798391144; x=1798995944; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=m5mQpjdfowwlXMy/+20lLPArYzSpbJnY47ituRJmRSc=;
        b=JLrOUEu1r+d3ZY7CIsYbQ+BNWU0jjH1uBK1ZdA3PUeGmVBTo4NUegepaM4OoWKtEOu
         tr52a64poqSse5x7QbmdSC0eCCEd/ejiHoCeVZc+JF+DdYB2Ybni6sHdrF/X0y+ozGmw
         JbE+CRBCNESrqS13+4yRBJneuOiwJMnNDcj7Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391144; x=1798995944;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5mQpjdfowwlXMy/+20lLPArYzSpbJnY47ituRJmRSc=;
        b=u3p7fxFL9M+JLV2uHAdjFNFgqfClkaHmEZ29bYEX7WoMWfwqJziJU0y9VD27jpCWnc
         /oUXUojYd/cQbuthwnElMTBDuSTK3l7PXKwvhLvMhh7CP3s89zt4mfmCJ/gYlzZB0g7R
         ZmWghNCreKRP5BNaKaMxDzJpW6pqQSazvWrNiboSHZZ6W8y4ISfg4q8SqDwgt2Pbb0Jw
         pkzuxn7xFBfjR2ewdfAAbjozlLXnwc0xGWvXgmekSGeyLfcaFiTJ67G6ysdGaCBSX0ZB
         Q7xuW/wjBKlm0nWryw6dMXXAThCuRgCIW8v29XAAXh2e59i52o9p7BZI599ww0xS7XS4
         OQsg==
X-Forwarded-Encrypted: i=1; AL+hErH7+xNl4YclejfIbgYTMOFkH5sBb10u4K9DF4UJ2ExUp2Mmhor7bSWAUNGWiAHqpr02Nks=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8LhKPoeB9wByGWoAcpm0HqQSFD1D6jbLzumQ99Q8mJZNGjVmd
	+VjHTgVqEMwEkHFAwF8dbBm+hABR6qq7gWR0pZJjYujyfg1nGL7NVWFHg3yBZXkD0S0=
X-Gm-Gg: AZFdTZdD3ujfUhaHc8kuzl30uyTh8LDDMaDaye7urWVWEvYNMWRsOYL8GU015GW//4E
	Xc7L8ddKYs9YN4T589IsY0jMJxPZrjFiV5LVnJao9w1XugXXNPPNK7TLRacNMmMuvl952ksbhgN
	8XsjN1X5QGkywKprQ1DA/RYUiN79g4xr1Fk+QHqxd5oxtHMt6Q6FM5YhB8BNoofLI5O4U8BxTTN
	kih/zS3rwU7JV6b3OgONHvjgzsD74sWipGFtcEx/X04dtBOhqNqWqjX64YW/4gvO50Fb8v0O+4V
	MCoQeOHQytU9Ytz9o7OUUCL+bo6Q+J1aX1X57hr5QXckjgKhaNwXLULryzOQ+v3MMNNzWdE4KkQ
	+BRuX4JR34TB54H4ee8YrLhNd9Z3Eu8/BkykzDDrQOimSJfAkpqTcYqN1P8atRFImJq7jHOsfpz
	ktuvk87x+gQWIIhC/XrC18A+uT2G5lE8b93QtxIBNZinN7YLcJ/xZmUpYiPEcfhL5x86gTuqnKT
	0Z2HhntadUowmPh/3R/1UdhoEyPlZ/TMyMpm9P/Hk84Cyaj0fhDSKCWRaUlZrw2B/YynyrQumlN
	jLqnz9fGuGEUbKJ+C07tPBqthhVIRlrvVcq0xtMIQ7ISaG8PDn+IsMe9EYxN5patn75/kycctMK
	oY1laMd5hrK0ai5h8yQw/WavYtbbnZq6ciDuVSEjaXACUqfVQBRN6axJxrc9iXfjmCGIKY0uaVn
	u47fLEFrA3V0q+p/s3NJiocSMVZCQTxFn1OGjXHUlOSaYdjmlzZxGLXEBqtq/R/5SsImPVeE8+d
	LDMnhVsFg==
X-Received: by 2002:a05:6000:186f:b0:4f1:492d:25dc with SMTP id ffacd0b85a97d-4f1492d2726mr24042212f8f.56.1798391144184;
        Sun, 27 Dec 2026 09:05:44 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm53915024f8f.23.2026.12.27.09.05.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:05:43 -0800 (PST)
Date: Sun, 27 Dec 2026 17:05:39 +0000
From: Chris Down <chris@chrisdown.name>
To: Jiri Olsa <olsajiri@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>, bpf@vger.kernel.org,
	linux-mm@kvack.org, Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Federico Di Pierro <nierro92@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"kees@kernel.org" <kees@kernel.org>, Jann Horn <jannh@google.com>,
	adrian.ratiu@collabora.com
Subject: Re: [PATCHv3 bpf-next 2/8] bpf: Add user memory kfuncs
Message-ID: <azFFY6JPXG5F35PT@chrisdown.name>
References: <20261105102343.311331-1-jolsa@kernel.org>
 <20261105102343.311331-3-jolsa@kernel.org>
 <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
 <ay_cEM8Cbzp4j1ZA@chrisdown.name>
 <azBGOkzK6Ekvuheh@krava>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azBGOkzK6Ekvuheh@krava>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Jiri,

Jiri Olsa writes:
>could we add mprotect kfunc instead? both mmap and mprotect kfuncs
>would reject PROT_WRITE and PROT_EXEC used together, bpf program
>would map the page rw-, fill it and then change it to r-x

Hmm, if it takes any address then anyone can still fritter about with
.text.

You could of course limit it to its own mappings like in your RFC, but
changing them to r-x will fail if the process uses PR_SET_MDWE (eg.
systemd's MemoryDenyWriteExecute=), whereas mapping them r-x from the start
is fine.

>in both cases it's the same privileged user who decides what gets
>executed, it either puts the bytes in the sealed file or loads the
>program that writes them, I'm not sure what the file gives us on
>top of that

I'm not too prescriptive on the exact interface, but for sure the code
should be complete before it's mapped :-)

Happy holidays!

Chris
