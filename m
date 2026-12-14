Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290603;
	b=OAqGym+h/NstMBev86Mu/BoCW5PdFin0eBJf49Jf6qv3vpQE/eCxU90qaMfkNP6G9sb3
	 OXIVkhUQR8IQJoBaIw25ww4MTjQwjsf5/rFX5UYOXN5/GJi+nNA8c7wrExDShUcIB+Mut
	 9xE74P0YrfsSXJtfhwWQo8C8r2romhCJkrRgr4Lu9Kdrx3Mop94EOehXJJsfGBYu/0i8o
	 15JsM4f7ME4AEd34NOX2bB1MFtStB9FCyJo3CB86rmsnvRBGUVYhXeaU1eD963gW1XtcK
	 Ua8ORKkN9RiZrhKZLSQ1dOGFLNj8rB86VxeuHfN6W2DLyXgkcNbS7HlF3Briotbn4Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=ejr11EKNY7VTwwgXegEbvE4xC3sRrKMPwLXypztQvKA=;
	b=bx2H2uG02JdMfgrjh5EW2v1iQsEEluFGZEH3gh/Kw6OxNnNGzWE2XK5ZLJmwhVCsmnLQ
	 3NCEG6k8KPFXcXsgc8+sqGjCoLbB4Y8ekyRYptGPeDPBNcUkcx23LRMEfy0hWH+1swk++
	 txl78GNBUJcuheqZNtjyUOL8dCsfulUoKrBA5rZlmwQ12LRAEvLfTOhrb8X8uLMGIkjx+
	 k7O+i+isOPj7KDfb/txc2As7W3PDwMsfTQh4geB/g+FyMD5itFbf5pj3WxDfbYdEKXx5o
	 uOFSrys7NHhNlP0CNvb6Rxcbs/FZH5rsifyfMBT92AVfCSG8XkPSw9a3n+JH+zHHZvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5iEUIoh;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CA3606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 23:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5iEUIoh
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-99e156fe905so410366241.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 15:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797290601; x=1797895401; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ejr11EKNY7VTwwgXegEbvE4xC3sRrKMPwLXypztQvKA=;
        b=E5iEUIohzynEOtNCvidGZqy3uNrwwFS0z0SA6VXEHt457C1wot8Sqn3xMgaM91WJfl
         /Bh95K2XwsvxB9s5d0Dses3o/G98wwhKLP0MeAVQobbqX6aA0mU6SsLqOkH3SElQT8cG
         3kr1jd1EoDhqXGDeVUVGO+ulAJfk/R5bMMD85s/CLOscyjW5GKGgyrUwIr1cLpu6fera
         Fmj1prxDhY5jqgldpnnc810uPGc+kdnA+7Sib2cBZbsgjXE7RWw1pGffG42h9DGELUFT
         gyCMSiUrgopisOfABFqC6lp9ccPECsnPRtDMXbJaFufJHJVHCoSnfFLwVUU9J5+Mhhhc
         QJVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290601; x=1797895401;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ejr11EKNY7VTwwgXegEbvE4xC3sRrKMPwLXypztQvKA=;
        b=IzJrLs+smPz2AtHfwRE56octSWJPLbAamG83XaL5NdrtOBktgCjcjefjZkRqgbMRD8
         ACnZOq2KkP7HjxoP9tqggnacoZnK+VK/JDe+VqMd3ieWOSQ5aglf4x4guR1w0ih/2gDO
         SD0T3i/c6dtXuXQ9utlgjyUggQvcKwY+Xiypb0bjjl+HXiZ/OTrdmR3Y13YedrZHWdQY
         GollOeoJ2aQvyzod9lv+YwK9V+fgG5kYwxx+8R6DAqvSwwce6c0e9FaEThcyU4+Syv4i
         YFotGIS3o9FFE4gkEUs79O+eg6YxxRxhIRGuAFLSJ7/uLoKTTVqoEaYqaATCdahtVJz1
         lJcw==
X-Forwarded-Encrypted: i=1; AL+hErFNG95tkLgBXEW9YB0dyAC492p8QP7denXUQj2ai6TPPhGPJ955vjdq5Q45kmj4ViyySU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4Qkvg5zj52WAG/DQRW/InHrgfMnwnG5IsqD+W1h/HJ6f3CjB2
	UPfXCjN+c5DFWkyk5zEwv23zM1BY58WeO35l5doPS76HbRu1Oyfl++DxuNsXVQ==
X-Gm-Gg: AZFdTZeA/MZmmfinzaHtbibclbWeoO8wHv8HP2DTSVnjpYFcaSSbO6A4ZjKoCzjFQAp
	UFu00LBKcvbxSP1i/JANS0RnlaXu2DhB3qEFm1wfmUnAI7nOM0rYwSycTQ17DBZXcVJ0zpvJBki
	tRqlyPyoK381K7Bz6W1lHXRkGjmPWqYHK4FcUFnTyw7DiLxScqM1SLgsqgmyNn6a7WH082b+cbG
	/cpjSUPhFvWuPzi+xnXHyuTNWbdW5NEF6e6lPiiOvCw4u5+gSTzo4DqmG296QJJ7EyaJ/FzhbkF
	kBedt/aIIRhRHbx5nGGwVSLP57RJntCbAbUkfLrHKpG47sff196iYeGFv0OG9Gfssxea39OA5g2
	MJZDpir4pAbTCh7U3/Bh513kGfmC3oSsf557mmkKakhv9cPGFLPltOLIHFyL3HzKRX5/LWGcda8
	G7aVMStL84Ti1CBJaCxPbUG/NiMprzhp9vqeZjXDXb+1nPyrUbpYo1j1V7GAxn5tKC/KNqVTyN8
	pN0cw6PBTpzlGBFvJlmyB/9t3jfPNzZLFOWM79OUG/6bwjOYbzun9nAx606WI+q50PH4yo0FWZE
	Nihx2WQiD+sZb/wOS2VwrWaEbbGYUyOKevFyWVBz4YmoGUD7wsXi5+PJugNW60heS3d4lRrXDYs
	1PrxXD4Y4+goyYOf7T60MVwFm3X5O0ARTqz1k4b5JQpd6dVKMwYUOG/g=
X-Received: by 2002:a05:6102:38c6:b0:7db:13da:e314 with SMTP id ada2fe7eead31-7dbbd347189mr133399137.2.1797290601428;
        Mon, 14 Dec 2026 15:23:21 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0803235sm29469137.9.2026.12.14.15.23.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:23:20 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 15:22:58 -0800
Message-Id: <DNKUC59U73KV.3JSTON7FGXUJ4@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mac K." <mackontny@gmail.com>, <bpf@vger.kernel.org>
Cc: <andrii@kernel.org>, <eddyz87@gmail.com>, <ihor.solodrai@linux.dev>,
 <daniel@iogearbox.net>
Subject: Re: [PATCH bpf v2] libbpf: reject reserved st_shndx for STT_SECTION
 symbols in linker
In-Reply-To: <CABbdYBNf7EruhAMeEk2hhB+-mVh9L=hVtdBkHKa-f1FHdoPWiw@mail.gmail.com>
References: <CABbdYBNf7EruhAMeEk2hhB+-mVh9L=hVtdBkHKa-f1FHdoPWiw@mail.gmail.com>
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

On Sun, Dec 13, 2026 at 05:06 PM Mac K. <mackontny@gmail.com> wrote:
> Later, linker_append_elf_relos() indexes obj->secs[src_sym->st_shndx]
> directly whenever a relocation references an STT_SECTION symbol,
> causing an out-of-bounds read and SEGV on malformed ELF inputs.

That's not a bug. libbpf trusts ELF.

pw-bot: cr
