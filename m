Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628343;
	b=4QHexRuY6/S+a1/r0kIaLAibqQ06vS53ZVZt80MGg1omZ7ExAO4DxddH01baXBQ83Hfn
	 x4P6vwLKtg3osPtGUH6RHnGASepZs1CNEbUhzAv4Zgyxi7BQlzj6GOfzCq5g+voWksM4V
	 +n9jELmxKBHVI/BDNph6JupOVlwxgrUxjMb3pMbCQbshV6hvodr6M+sMTCOpFO0+FVkVE
	 jl+qUzMhskcsW+GTOMmRyVXxUQ7XVOtFIho0qe6j5gVi4nUs7bTXmlsa3JXIu3E2HEJc8
	 E2ZI8waoLqVu/Mp0ZU4jC3Ex45TeEcAmReVymKzF17cPd9XZ5sZ5qGaAg/NJ24BOjyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
	b=H5eNyEdaFvYTAKrGjLPyfWuqXY/P+XUoMAZeKfVPl7TE1KX4PLJgFSJlxT0EGvBpGVur
	 ALXHoaEg1U9VovIAl1QiN4gK9m1JCHgWdlP2vdSuOeLD+VgLfKPaNwrhGi13vmPQspI6X
	 FkoCmihTpzQWgGOcK2fqHkdwW6PyCY929a3Fj1dLQMXNs9KUAhyXDS3bc86soo0dy6Ff0
	 ckACyh+popIX9xHbjSXgrL4GeEpHnLL1z5Ew2i643ycx9aKKbYANDhMLK9fW6OvOcXOTv
	 aWh+txYx7mJ86AWrpFTutkmKqenpxQ/D4jFpys21RMQt7pYutPY6FJY0Mp7hrtBGybg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LtTmG+gN;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F345606A339
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 21:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F345606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LtTmG+gN
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so3068031a12.2
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 13:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797628341; x=1798233141; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=LtTmG+gN4qspf3kQmYaMDRL2boWD0DxBF6sIkCx8vukyrDBzk2aRYUePfhddnEJGO3
         w8FYONU1M8MmmDy+k2Ewqh9KtfesKc0D9xUrD0tt4hedr7eZzU0wtd+CBQFrCBW3tGP9
         ng127MP0TUl0fWaH8Hlf4FljX/odGt2gusO6I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628341; x=1798233141;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=XEXQN5gpjWqVBCMGqOBuoF/kPClkcrwAg09uGOt99Jmn5vtNwwcUrFfxMiGD75k2ln
         cFuRIuAQUUXpsvA8x6Ny8wOY6BHyU5IUyh+b5aHnw9QxlQt8GL8BlxyElN8O22MrXi5l
         fOrO2xfOW2pV1e2MO03LH0loX4CcvLFl+4ERA7Wk/k0Jaah53EEYGnihCWom7huUy7kN
         XEHysAs9TrMP7I9wZyWNfOYMn2gTCFC+qj5dJNUXTiUQgJ/5089oE4wl+nLhfgGXa3Wq
         yof5/cxN3F7yp3bvC3UfOXxEdbRdX0avRHs88+SHBU83GtXZO8IJaJUcvJtiozv5PCx1
         CU/Q==
X-Forwarded-Encrypted: i=1; AL+hErHMN4nAzUr/nvIb3tBz8P3A+K9MELX7Hy9M4jHmTH4wUQ+eYERPuGIVyIyUSUUfz5hrIyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6J1+SlslvsImSrGo2AxpyO7wWXbpF2mJv8E/sjq2qBkNp7bX6
	CR7nycZ3afIXYyivhWt0ZJKzFng09hMX1jUEL2RoZLfkG00f0kAD4uE0P3mICo/berSRP3UGuIm
	eU2CTjK4=
X-Gm-Gg: AZFdTZe0HBBaWo8lwgfd8xlFKI6wXETarGY8kIaxseUOJH5QtIWHHcfABWLBOO6VjV7
	wkc+1UY4IIifSqY4iFunExj+jceg0nkVXyrmag60elSUB2onDFhUa20TbaE2z8RxV4X7GGuOdSw
	j422BpzuummntPmU8eFFxxe4sAHfGQITEOsrFQ7PR6/af+vjA0La35e3Zddy1HZeaJO8ihLSqfj
	6Skd29c2yxNTvga2WpIhil8Fu4AmxOHo2ztYNlke9yeVI8Gi8ayPXgtlbWaZtCDD5n0uLCW25oY
	RZ6oSCC70c9vERizwobGHBej4N365jO6q0FbPkjc9JEENhkSLQklDwRv094Q5YPuDGrtgNU2Qox
	4sFjIbhC9bFvP0eaykwHsDHnVWQ8ta9It/svBgdXqNvE7/9WczNM+zC6WeHyLNEzb4HTja20b5w
	Rovc5tgImj+m+uEVs6V2sZNomcvqZqJqPtqXBtI85nz1s+bma5gSB9LFhgYF1cevc4W6R9tEFul
	afnbl7gIr8fS8Wker3+sBrDEi3tIepmgKB+g5P370p+9eFp1ISN0oOnSSGN/xJRevn2w2OJy6l9
	9huyG9B0RghoaWetIz6OBrW6mdVHw4ld6Cyuim1dZvleKO15+WwWm0bIjJowxAvIvmQw78TNoKu
	InN8JaO9ibSiKtW42gL/7zy1W
X-Received: by 2002:a17:906:d555:b0:c51:24a7:deb7 with SMTP id a640c23a62f3a-c56a3273134mr502839766b.3.1797628340709;
        Fri, 18 Dec 2026 13:12:20 -0800 (PST)
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com. [209.85.208.41])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf3ccsm294397966b.56.2026.12.18.13.12.20
        for <bpf@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:12:20 -0800 (PST)
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3055717a12.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 13:12:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEoNej4rb51dwPalqjMSMJlXsri0QG7wlgw2Vmsd7AeCsOTGWaWJKj8EM15WL+3KTY4Eyo=@vger.kernel.org
X-Received: by 2002:a17:906:99d2:b0:c52:701c:eab3 with SMTP id
 a640c23a62f3a-c56a3781140mr474633766b.43.1797628340420; Fri, 18 Dec 2026
 13:12:20 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:12:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
X-Gm-Features: Aa3M54o95HNiAYG1zexdfcRGdsuHP8w27qUlDj0SQ9b4LELZMjN_mhH_6d3haMs
Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:22, Christian Brauner <brauner@kernel.org> wrote:
>
> +static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
> +                                   unsigned int end)
> +{
> +       /*
> +        * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
> +        */
> +       unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;

This reads really oddly to me.

If you need to read the pipe head once, then read the pipe tail too,
and use the

        union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };

pattern and get that head and tail atomically like they are designed to be.

                Linus
