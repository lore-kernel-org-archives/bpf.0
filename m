Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798325823;
	b=nhNhzi5+6Y7LO+gQ1HpA4/t2hAEyUsYj9UtCBjPfI06bbdxCNwqecD07MryW0GOj2Ip1
	 XjguMa3ceyKDWLi8lqS8vM7WntfZbAqyWU8MRl/hwKjHXlJNkxM//nqrV7/P5GyDKPmZL
	 2yIcpj02sXWmG/Ssbs+924MNA5hADZG5DUaSvE2bso+VrpDkRWSGJ51dJqIo15WgresR3
	 FfHFHve+UkdS0DkydQZzOfAlqfkKK2KcgB3GFN0Aif2WGjb0sdlgx0Q8UsDYcFA7H8iJ7
	 GtnbWo1NNpLPEUJf3sCgm4fTOsh8xKkT23/7JN3wPd55jN4nM9AIVB4rVagK/j3yoHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798325823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4Xgf/GvkDjdROWYyoos30b+3vKc0mwR1/4fosxTihj4=;
	b=gGNwtX4FHwn7fctiBp6YxSC0wyw3iA9rbeCmpjVnHXPf2Faa61xLqOMGqrHIyBg04pCU
	 A24d41ksW2pEhJrl025EN5/t6vf54xjwKConXYKbaq883e3/207V13LKCpBSJekU++V1u
	 ttNMwE3E3o2wNeCWCUFCwKlbH7YPhEgqub7GKZNBuF4DgbG/TBIY7MCeVfzQtvA5tsk2z
	 pj7/bGJSPY1rQXEDYD/4DnZivOsgAznoWbDxNrqLhDjiNL2JiHM3jyKlgCPRGfq6O/W0y
	 uZQoODshPN6mmCZsTO59Rfj3MY+um+a42IthX2aXGtjosNwjLb0HiKdMouCNfMJHZmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HdjwEafa;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D4A606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 22:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HdjwEafa
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso26826805e9.2
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 14:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798325822; x=1798930622; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4Xgf/GvkDjdROWYyoos30b+3vKc0mwR1/4fosxTihj4=;
        b=HdjwEafaoTNrGOa95g0JxDlXImyM3QjoXFt7TFpcg6SXFphd2i0KgNJc6DjlkdGDc4
         vcpt0GI1gv3j9qXK4mI+3Krva3+A2SYGhUI+hE9SJ2PwL+tek6Afx4JMjJfj8g9sVzyo
         6fUDefodh67Uroa8FiXgokb3rbbT+4tykc9MfM5SaJ739Lk/AULvgXrtoON6JNrFNNQR
         e4JvUZy1YVtg2NoEzWTaRwOiduwQMCXO/AXiviixiMRmBzW+ZbGN61VOlW1uj2581Hy1
         Bp+0QqhJfv/zp0XVUf7SjBwGzFBjGsC3YfWORPE0jKls4FxaXSORN27oWSwS1qHBdm9e
         x2Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798325822; x=1798930622;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Xgf/GvkDjdROWYyoos30b+3vKc0mwR1/4fosxTihj4=;
        b=rxZv+GGUThBJk7J7WAsnH7n1/1Y9wKl5qoaoAAx16kuGmQ//PK77R/IBLji6UhpMFX
         T3400rBdzUpvKHCGJng0g2DrI3rkq/qjZ21IWf3kjYEHn2T9mmniGm6tRe5y4/U7ZbXr
         rk8rpFscgy8vdtyEg6muuq+aJ/0NryBP2qxlHzb7qDS+Qyq2sFeVP6CdlTKYKSIePXwh
         /50fJtjmVmJcs4wq5em3RGfUmrDrEwnpWUefGOxlyoQDApJEx97AxO94KCCDchYco6qE
         +T8nbsG9XLpmD1xHNTUEQ2i5pXXs9lf5+Q0+rENb06is6S/EQgZXbuX7TeJ6JQ/zYdKr
         woog==
X-Forwarded-Encrypted: i=1; AL+hErFcAAMds5xC8JWj/qZgXb4V1w0965fv9Abc45/vfPBTrfCvepkt1LreG0H8Vbq15P+SDTw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8M/A8fCJsASLh7MsUxv9jU2maqPjnZCeI5BzEj6VvS5ceZfZ0
	p8y3rVCA0NzQnhSIjj9m8gC1pTlrUH+O0hw5OGoJRoBFOL/8f+DYCkXd
X-Gm-Gg: AZFdTZe9zceVd2ymCV/6ffYFKv+5rOqFKGWaPlP6uddNa2Y9faMM0FBxcMpP900yUZ5
	IUQmOmopo+wQDDwBuH8+JDvFWlFmyYa+X0EbZ7bNc5kR1pzC23ySp/QYrHVIFaqfRvyNg4gt1nY
	q7UotH5t9w1x9j5n5at+4cXdbonAGnn/3DjfP/vmqQFStFWEquk5ahV+hLuYCl1t93JmgEaV9mi
	M5MtqUBWOrHTk7MLpEALfmS8xDcPMdIv/OUHJuzFtc9Lp6tlpqoU0/sXw5ohCwI8Xqv1qzvcq1q
	DLsPMoUG8J62IiQeyv+EOJ8iR8OtOMiCbIBvHyqBpRjptRKIp/AJ5fuJ6qz0nBtpNOhMQgUyPd0
	NH4QEfmDbmOt5GhLi0gqGwz8S7zzlPue8MWICUUTtxOQvDDXxR9TnTI/qqrh+vGeJvvTbEDuc64
	zwSss1Ec61Y0wMI+1ZM2xe5461bcz4BBxpGUHxY2cW3c2bjkH6GUkhr2TX08sCbVKl9BOBLRHMb
	N9PJEcsV4MOsTLd7aCnchowl3imGCMBqX2cPhokTc/FTaABEsq1YH2WAwDfXgMCN/apb95An0+w
	l30GuOAiJ0dF3opV4rMEitNlheCmT3M9oS7xHA==
X-Received: by 2002:a05:600c:c107:b0:4bd:828c:2304 with SMTP id 5b1f17b1804b1-4bdcf85bd45mr201464075e9.1.1798325821644;
        Sat, 26 Dec 2026 14:57:01 -0800 (PST)
Received: from krava ([176.74.159.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm418420945e9.4.2026.12.26.14.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:57:01 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Sat, 26 Dec 2026 23:56:58 +0100
To: Chris Down <chris@chrisdown.name>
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
Message-ID: <azBGOkzK6Ekvuheh@krava>
References: <20261105102343.311331-1-jolsa@kernel.org>
 <20261105102343.311331-3-jolsa@kernel.org>
 <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
 <ay_cEM8Cbzp4j1ZA@chrisdown.name>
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
In-Reply-To: <ay_cEM8Cbzp4j1ZA@chrisdown.name>

On Sat, Dec 26, 2026 at 03:24:00PM +0000, Chris Down wrote:
> Hi David,
> 
> Thanks for copying me in.
> 
> David Hildenbrand (Arm) writes:
> >NAK to the usage here, please send a patch to remove FOLL_FORCE usage for 7.5.
> 
> Yes, agreed. With this a program can overwrite the .text of the process it
> runs in even with proc_mem.force_override=never :-(

hi,
I'll send the fix for 7.5, sorry for not cc-ing you guys directly

> 
> For context, FOLL_FORCE is evil because it ignores the protections that
> userspace chose for its own memory. Or that is, things made read-only on
> purpose, like .text and RELRO, can change underneath the process (think
> Dirty COW and so on).
> 
> More recently, just this merge window d0c30c99c3a9 ("selinux: require
> PROCESS__PTRACE for FOLL_FORCE introspection") closed a hole that was used
> in a remote Android exploit chain. As such a few of us have been on a bit
> of a bent to remove it as widely as possible.
> 
> Jiri, I'd provisionally suggest the following:
> 
> - Make bpf_copy_to_user() a plain copy_to_user() after a bpf_user_mm_ok()
>   check. If we only drop FOLL_FORCE then it's still a remote access, which
>   ignores pkeys.

ok, we use current now anyway

> - Reject PROT_EXEC in bpf_user_anon_mmap() for now. Programs will not be
>   able to fill an r-x mapping any more, so otherwise people will just ask
>   for rwx.

we have a use case for executable page [1], uprobe redirects
replaced function to a small trampoline in that page, which loads
the new function and jumps to it

could we add mprotect kfunc instead? both mmap and mprotect kfuncs
would reject PROT_WRITE and PROT_EXEC used together, bpf program
would map the page rw-, fill it and then change it to r-x

> 
> For replacing functions, I think we need to have the code ready before it's
> mapped. For example, userspace could put it in a sealed memfd, and
> something like the bpf_user_mmap(struct file *, ...) that Andrii mentioned
> on v1 could map it rx. How the program should get hold of the file needs a
> bit of thought, but.

is the reason for the file that we don't want the program to write
the page before it's executable?

in both cases it's the same privileged user who decides what gets
executed, it either puts the bytes in the sealed file or loads the
program that writes them, I'm not sure what the file gives us on
top of that

would the mprotect way above be acceptable instead?

happy holidays ;-)

thanks,
jirka


[1] https://github.com/olsajiri/shirudo/tree/pr/jolsa/replace_trampoline
