Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290019;
	b=DAkJl/4vQKNainKjW0XCTR2XDQacNQQz4QGdWARY/m2hfv/7fxIy2L+FV5FdvzJOEgJy
	 nLPZ8ELAiRRS6Qt1PFHjKo4LLw+jDyZIF4XsKpVK9IbGRZWyoQHjoG5M1gAMiZa++04D3
	 ILl6pf8vLLrjI1SgEK3qNRYYQCIirO8e1OnT07Zfo5clVoRbUnQrLHEEHiV7ExAaSydVR
	 orgnKPDqonDfVbHuCy21Fe39TvDQPwhiQXaDaA3YR14T78qpSuSMVqD5rWXXHpiSFk/hS
	 HeZ5K6jkV5KMhqv43il4UxNdUVCC2f1EBLt8uYp1bN2pCDRxY5DcLeNEgA227U1+nNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290019;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=new7Mr5YlLaFZi48RPU7NlyX6E3kpaBUhSgo6+ARIxc=;
	b=hPzHJifebUyLCW0tinMVQS8yTSUmJ0Hb8EfQ0To2/Sz7yj9yCC8dSDq5tpDu92DgKFBh
	 XZzTTvkiUjZ9eKfohdQUwFplyExWiFRA9CVi+YUz4kmAZVPOdqQQWMuR18JrB9mciDg9p
	 kgrp76tB9wvYxMZfWHpWILOQDUz7bZJZn25OuWyV3yw5fj66Wm3TumjEdqWWRfS4pgmdj
	 aiUUBe/IWW0M+2wr5GZ7YYJT+Q5C05TB528IZH3NBbkO39FQwIMeO4PdFdRSkyQIfevc4
	 2DKxh4rjWPjcNflCAVyesz7oQG76YxgBFA4kAEUyiOMJXEzH2yhlMd2mhLdVxMuy5MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNqwtDdK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C01606A31D;
	Mon, 14 Dec 2026 23:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNqwtDdK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D6081F01564;
	Mon, 14 Dec 2026 23:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290018;
	bh=new7Mr5YlLaFZi48RPU7NlyX6E3kpaBUhSgo6+ARIxc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UNqwtDdKvlziZtfcJhB6yRLEd512Jc0vneHiCfDFK4e0mUI6sOcHp4xml7/EOPYaj
	 cw+Z7SKDFXverGJ7eNJOrsqSM668GbKwsJnf379wNFlCd/AbWyfY3EC2S3lYyhxBZW
	 pe5upU9WOpKarOgMZ1urkbE4GjfmdS/yDYUx6gawskOCHz9nlNt7iJianfakXqva2u
	 /YXXXPvU/dhEJxrl6jGMTPHa6sbMJp5TBI19rWIJMHE5HID0Ol9pOdKd/OaZgQkjwS
	 VxcohWalCW9rFAKVThRHMsZHG9I4wUnCpuIPzJPfcBI+4FGS3Pxs3VRd+7biVxgS8m
	 Y1XZeHOwdmtTw==
Date: Tue, 15 Dec 2026 00:13:32 +0100
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Message-ID: <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>

On Mon, Dec 14, 2026 at 03:08:56PM -0800, Linus Torvalds wrote:
> Look what it also points out based on reading your notes:
> 
>  - exec_update_lock: proc_ns_readlink() copies the name out with
> readlink_copy() while holding the target's exec_update_lock. name[] is
> already a stack buffer, so the fix is to move one line after
> up_read(). Christian's planned lockdep marking of this lock would

I already fixed that. This is part of my ongoing big exec_update_lock
rework in https://patch.msgid.link/20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org
You're Cced there as well afaict. In any case, after my pull request for
v7.5 land and the exec_update_lock work linked above lands for v7.6
nothing holds exec_update_lock over anything anymore that involves page
faults or other unbounded fs work such as closing or revalidation of
files. I can also pick it for v7.6 up to you.
