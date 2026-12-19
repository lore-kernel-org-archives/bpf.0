Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655620;
	b=QkLqWKgfDcqXFXSYldRbbMG5FJIfQjy+oWtHLUG3l8ZEy9Y5+oiK3bOcCDwiiKrKUkAu
	 EZh+nHUp7+ACb5rp3SFChS4pIrBOwvoEx6nXt5l4l47lP5sVDUJcFSuZPRBPi+Hg7U1Ih
	 eaiGEJJI+q4YmQsr+xGKyVHxVPveQlEJfmtfecCo2Lmw7qIj8KXpnMvbH5pbkATXLOCao
	 nUaBglpfnUlxAn9b7Z+7SR86duQU1YbxgdsEJlJJxoRXss6UchtqjK2IzkUUIKgXfk1He
	 lZVFzHAZ1Mp9TY7IueiXOPz41wJt6DYJ8DuVNwakj5V3Mx/BS7Uu+kmCUVPv6R6q4uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=niRticnW5RG3XOvKRhZtDlKbwK0JECrTjQdoNSu3vGI=;
	b=GWJCQVzTieZ8W/mWAHLyhb4GXTOSQLFlZExPdL564uh7jFplKnnJ9FG75n3fC85CGBRO
	 55YSB4mwim2kLhN8UZAZTiZ1jrqs9OqsMetnthB4Ox4h8RYKhG5CwR6u0R5OsGL84LGM8
	 HCKVP7r/IoxWtO0YDHv+DnXkRu01pPPfxO3zSVKRvE+7smjgUIqm2+PhID5xe9oGV8U6n
	 p5BnFSxJVktlVJ8PqsJY1cIbkc5oNWQQF5FCbqsa/aA3wNblwgnDKNm3Ru9AEdFHKKkdC
	 2xZbwr5A7T65Q78YfJRg6CfS34SOSq7UBIsH723NZ5hway5kjTEw2+vpgpcqFOnIDjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDTZ68ng;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A774606A32D
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 04:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A774606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SDTZ68ng
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so836946137.2
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 20:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655619; x=1798260419; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=niRticnW5RG3XOvKRhZtDlKbwK0JECrTjQdoNSu3vGI=;
        b=SDTZ68ngO38UICICnuDe50+7YxvY6ydFbDSRT1KOFeBymODMO+Exqni72byJocTh+o
         s1/pC8cSbiAInnwNJvXQx1zKxakkQHOzYySaP72pry466JAC1dLSVRdI1Php5RHqep//
         mqN3U1q6n8qM+f2sCw27Ojto4xTuqDTXB3q2hqjEE4k0R3XhJg7zwoif2wOsJIKvKSMS
         4oRWZ/nSaS++XeVUCphWpgY6UdJ819K2aj4gCq4AtGATy9qLm0XgZH1I6pDkEjA/MHAN
         CUGr70bSUK1SzHWlWcIZR5y9dQ91Wos6isiP9esp5XSoNFHm319+T76SXCWkPc+CAgop
         dorQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655619; x=1798260419;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=niRticnW5RG3XOvKRhZtDlKbwK0JECrTjQdoNSu3vGI=;
        b=L/yhja9gDeY+shonElm7kz0PpfcW/ilV5TLNOZbw7L4ck2MGdyFgzlbF1sBceA3IlX
         5oKu1jRFrZp1s2GSPfTyf1/wi4l1LvIyKr2n4OOKzD0Kz6EEMK6WFZnN8VtJ/ngQ6XQ4
         sBi4W742u2cam8R2R1tHBMJSazMGBnC3lg7a5RwOOZBfdFjc12g9TRqKhlWDQCTeD0VM
         SJERaDu6H/goa3BAMoXdROojo1gUKCWPNDiJMcZ/6HifT7c+4DBytym9D70icMfajhFc
         3HGXRs2BbPKK+2+zdEW8MQjCTMpiaL3tah893ag4jkUSNWhe9uv4GY/4l6lfIz7MYP+j
         egjA==
X-Forwarded-Encrypted: i=1; AL+hErE3wTH8vCUNtYtmC+r05p1wPhZTbpJo0erWV9+voccNzLV748YGDxwQbNkgVDlvVaN25Og=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+FiR+zte1r2v1lxAYznuYTfN7PifNaJO/6eBTIswBPjbi+Y3M
	jvUFLgPGtSHBfK3suy+0PQZg3/pBsE5D6gfm+G8GRmei3FQZS64pRFwK
X-Gm-Gg: AZFdTZcDOJQ+b6fE47r0hJF9XpkgmBLSEyj4/grU7ZonZFbYtNAWLwpPu0nVna7/Wqq
	8PQvut91yC+pJKetZXiUU/l40ku4D09zH2mhmfrVJln9NoT6KGgFZnzva6pvgGwLlgMlmDRw3ZL
	dn9NKiO6lX1137TWWNIMkmED1/0A7oBgf+270lwVgDNjBZZZofrvKmpHy/gYy4gdLjPMWPV9V/u
	pByQeLACoTXYAu8NsuIvpMIvM6SWkTQgTOmRjl41Fuc6BrAXiWUWebQFtkBDdUXApdBFr+PgH93
	EVhGznYIFhuGyjvn65YaRPB1sW5pbNzPOMIVxss9lT0nbNEAv4CCZ3mtPhKAK5d8OnGSzwRKoY+
	fj5hmmp0Oj0eEbTN4Hagrm2DyCxp2gz0vloWFUcpI7Xio1f3G5YMkyD2mWIs118aEZwNfYMnzsP
	yDuw1zInqqtv5zPcMIUQxbXKig29fiUsPXSO30I2iIupgS3IFeJ4kVoc6l2E2V65HXNxQZAGxSd
	UmI8d8PtpciCcga19pUuBEXH+WA0nZGnE/XBnu23qC6vv9KqPTxGZ2U0ht6h+FdCXpe6gq232r2
	7PdoTlIspBEbgm77c2O0r+SHVgFgRDHgcv6Jl0LbJ9QqotZcE5+o/lvVkM6GFwVpyaKXw/yJU/h
	iNkDo2qbA9ghK74Z6c8zVnmnvgwzSTVUo01hlw/UZ0JNMf38VLuMAjTaQxFeFaXRzuKUcFwcLCw
	bI
X-Received: by 2002:a05:6102:5127:b0:7dd:8006:bade with SMTP id ada2fe7eead31-7dd93025882mr91258137.7.1797655618896;
        Fri, 18 Dec 2026 20:46:58 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a2c1sm241166137.2.2026.12.18.20.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:46:58 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 20:46:55 -0800
Message-Id: <DNOFQD7CV6JQ.QOGA9SL7PWQ9@gmail.com>
To: "Mykyta Yatsenko" <mykyta.yatsenko5@gmail.com>, "Alan Maguire"
 <almagui@kernel.org>, <bpf@vger.kernel.org>, <andrii@kernel.org>,
 <daniel@iogearbox.net>, <kernel-team@meta.com>, <eddyz87@gmail.com>
Cc: "Mykyta Yatsenko" <yatsenko@meta.com>
Subject: Re: [PATCH bpf-next v2] libbpf: Fix double munmap() of vmlinux BTF
 on a parse error
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <9a708b40-5da8-4bdc-ae68-369af3e7d88b@gmail.com>
References: <20261216-btf_mmap_munmap-v2-1-4a30efa4127e@meta.com> <31a38d03-e071-4e5b-b06e-38dd8e1a6ec6@kernel.org> <9a708b40-5da8-4bdc-ae68-369af3e7d88b@gmail.com>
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

On Fri, Dec 18, 2026 at 10:53 AM Mykyta Yatsenko <mykyta.yatsenko5@gmail.com> wrote:
> There is one path where btf__free() does not run: the calloc() of
> struct btf at the start of btf_new(). If it fails, btf_new() returns
> -ENOMEM before it takes the mapping. Without the munmap() in
> btf_parse_raw_mmap(), that path leaks the mapping.

when sashiko says calloc() can fail, pls ignore it.
Have you seen it?

pw-bot: cr
