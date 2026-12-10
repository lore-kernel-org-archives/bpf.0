Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897466;
	b=ms73o5moj23KIOiqq8hFpo5AQ9EiT3oyy8vCFBF92IR7001HOzpsJWRqyyPOBPGwE+fE
	 zI+7l2p2picIGa5zon3CPqu82tIt5yhejBvZf/JwT+YRaerFRuaGtcfCoeh6PSgemmHyl
	 lmbcLROItKfXspRrLE2vlq0wDf6B3/dWWNqx8Lbq4tXTqptiHnaHoNC5bx13b5qN1RDIT
	 48ArrOlYB5DGsPPfOC4JDW97uJ3G6/T5UFI8QGa8BF9lXyiT0VFXwJAGmFuVRqqRui6ho
	 mTXYkUXq3ZgRfAAY1KhHRdKQPoUSdIfZgeXFJDOpNZEUc3Ip1+yhBr2QpP24llMCHDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ePZN1HA1q1LOTNiSAMMNSdDYdw+zDVePcKe/h1hjJ3w=;
	b=AX+TCOjtdgQn5GMZr0wbWdj6qmrhaj0J1I1UhBlrsWQIAU69D3vzHhfJYrzOxvmqvQJX
	 dTPU7G7pyXE183Hd9TYSVAxh4g2iDSK7dLtF6a3DWe9giA0h2A8vDYRBk6G9S832Wlslj
	 LZTWCvHdQ9rbztP7NpkVT4am3KYDsnAgHjcxdycvIu1BY/DAV6dmP767PSGFsn2LfN+PW
	 tcBDaSwqmHkugo/QDun1Lx37ojh+6e4es1yMO4LtxwxW20WTQGe9nP55Dng6zpCMOgChC
	 J4TKK+s+T2z+G4vp5gIZBsbb/XDO0n+xBYrW1maH25nO0lh8O91I8WiCGuOWD2lVhSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DR+e9uAk;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2D1606A690
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 10:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2D1606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DR+e9uAk
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1cb35093so3042215e9.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 02:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897464; x=1797502264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ePZN1HA1q1LOTNiSAMMNSdDYdw+zDVePcKe/h1hjJ3w=;
        b=DR+e9uAkM3jV9AiS7s8lIfog+BkpD3s5RI718Yzibd2qgxLwUquNfmVm5y8NgszXkc
         ejMb0ChNiwYXkXBkPe4EU4c+qGZguQT3W3T6ouGgS0Xs/ToC5Q0aalEfeVhDhabFGChh
         AUexVzaqw4mraIm4bp5Ej+HC87tyQwIlYe1NPPT8K37cIoTS9JJp9OwV5cqZlNiSRWzU
         TQyNEu9zoLlEAbeOfbvEEz/gTGVUpVnVJGmebUtg3R++zxXGbKOtYpz5HJIDHxxSXxiY
         D+pgMkbeGZRZHbutyaVM+wtrEkHIaWby1e49OKyOkn2i1Xkzsh9eSFjLVK+VJRWpzl4f
         iMsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897464; x=1797502264;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ePZN1HA1q1LOTNiSAMMNSdDYdw+zDVePcKe/h1hjJ3w=;
        b=lhoHNtJP3+nVh1VNOPd2mSqwD5lvK4E2ohX9P8a23y/1q5WG3N8BnuNRvrghczQg5p
         j6gc5ewkkzat4Ue2VD8Oi0KJMNd2zyW9qtQHHyq7xFA+/nIhdObPewRvOcyxhnl+A9jq
         A4SL7Yb9b2nLVAW32dBhchoc5lN8AuqUb5r+oGG3aaCgSLXRuzZJv5By3nKzkhF9dV8M
         QzDsGiIH7EYtShQUXJN0ux1FQ6peLhYne6cHFqzMn68OY3OcPxlaJz1hKI9kNGq+s77B
         gGvKJSPg5DvU/SD/bkkfNmhFRojnTkg2AO86PkSrXKB8FIjVgyON18QRkYn5VCftlR1U
         ebow==
X-Forwarded-Encrypted: i=1; AL+hErFmReW7BVEWSf2ePOcuHJGyV1NinA6KTXiPcEao6VH+FsP6RJYuj+w+BqRxQzSnt9c842k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WTd3tyCxUZPQgNEW6QXsKON9Er5vEiqzq+6a5eUaDNxxMvkbt
	A8aiFb2LoPUKnOIj7qgNvsOv2WG4OPmkVw+f9Bprlk6+TQNJ91dpVdEC
X-Gm-Gg: AZFdTZdTS5RYIXNtpI53Gt9eh4RjTGWclPr1EzvrMEe0rh0T8D+KCaIlLgu8F2URTCB
	fnfZFEISpdcygNRmFRmFPCW3eOuycEU1Q9gcyS5pN1Hk3g/5UsL1OAO3RtAGqUmxpRBVHLvv/G5
	JnZayBgPJBd0Zbaz1XFs32+a4ghytDK/eOT6qBjQ3r12xiR/rr0kT+WsA3P/TW6NCuIGiTCLIoA
	e4dG+QkzDJK1DJZ9bvVNbGviKwV59G16oAOQkAkIyi7+cgcsaetOjzcBZpA7FjO+KkzmYlsvVce
	jV2MkhaFDLxVYtD025RyIjkP6W5n0I6FS3YQI3RTIcdt5efnItz6MlSo1o557qERtK2lyNnuoqM
	r9CS6nFXbj5HUKmIzoil/o7p+rnBCtvhzSTYbA3NJ0t+/DupuSc6ioJVN2WOCUl5rCffnWVN23Y
	/EBV7FgQXhQkOBPZeqDvHxQATnzkWIZqT70Y4/tFz6KlfgO0v05tGYAFy+h3lRmdYchbe1GHmAM
	LGHcVKRRpydPrPCLggn0t5+6JM4XHuT7o3iE+25b+YvHXbabi8jp1LMbsjjLSUa7UxxFoBNyf+G
	M/O8SQDZykUKCWUw4By5SZylL/6yQFJSNsbOU7M823E8Yu0D9rhnbN/JWusvJiOldw==
X-Received: by 2002:a05:600c:290b:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bc0ed37829mr73997745e9.30.1796897463373;
        Thu, 10 Dec 2026 02:11:03 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc24306bf5sm2024535e9.11.2026.12.10.02.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:11:03 -0800 (PST)
Date: Thu, 10 Dec 2026 10:11:00 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand
 <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov
 <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
Message-ID: <20261210101100.143fade6@pumpkin>
In-Reply-To: <20261209163830.476066-10-jthoughton@google.com>
References: <20261209163830.476066-1-jthoughton@google.com>
	<20261209163830.476066-10-jthoughton@google.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed,  9 Dec 2026 16:38:29 +0000
James Houghton <jthoughton@google.com> wrote:

> uaccess_without_mm() is inlined into every user copy, including every
> copy_{to,from}_user() call site on architectures that inline user copies
> (such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
> adds either a __bug_table entry or an inline slowpath call.
> 
> Keep the NULL current->mm check inline, but move the warning into a
> single out-of-line, __cold function, uaccess_warn_without_mm().
> 
> The trade-off is that only the first offending access in the system
> warns, rather than the first one from each call site. The stack trace
> still identifies the caller, and the access is refused either way.

This also adds a function call to a code which might otherwise not
contain one - so reducing the number of registers available.

David

> 
> Compared to the base of this series (vmlinux total size):
> 
>                       inline WARN_ON_ONCE()    out-of-line warning
>   x86_64 (def+KVM)       +894 B (+0.002%)         +919 B (+0.002%)
>   arm64  (defconfig)  +40,948 B (+0.095%)      +24,601 B (+0.057%)
>   riscv  (defconfig)     +888 B (+0.004%)         +881 B (+0.004%)
>   ppc64  (defconfig)   +2,836 B (+0.007%)       +2,413 B (+0.006%)
>   arm    (multi_v7)   +62,832 B (+0.195%)      +18,521 B (+0.057%)
>   s390   (defconfig)  +67,899 B (+0.222%)      +48,896 B (+0.160%)
>   loongarch (defcfg)  +58,496 B (+0.122%)      +51,381 B (+0.107%)
> 
> This saves 44 KB on arm, 19 KB on s390, 16 KB on arm64 and 7 KB on
> loongarch, while costing essentially nothing on x86_64 (+25 B), riscv
> (-7 B) and ppc64 (-423 B).
> 
> Signed-off-by: James Houghton <jthoughton@google.com>
> ---
>  include/linux/uaccess.h | 8 +++++++-
>  lib/usercopy.c          | 6 ++++++
>  2 files changed, 13 insertions(+), 1 deletion(-)
> 
> diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> index 067f919e4732..bb8f5a111b3f 100644
> --- a/include/linux/uaccess.h
> +++ b/include/linux/uaccess.h
> @@ -25,9 +25,15 @@
>   * that keeps user addresses belonging to a specific mm must check
>   * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
>   */
> +void __cold uaccess_warn_without_mm(void);
> +
>  static __always_inline bool uaccess_without_mm(void)
>  {
> -	return WARN_ON_ONCE(!current->mm);
> +	if (likely(current->mm))
> +		return false;
> +	/* Warn out of line to keep inlined user copies small. */
> +	uaccess_warn_without_mm();
> +	return true;
>  }
>  
>  /*
> diff --git a/lib/usercopy.c b/lib/usercopy.c
> index 9146c729c47a..3d547ecb74df 100644
> --- a/lib/usercopy.c
> +++ b/lib/usercopy.c
> @@ -26,6 +26,12 @@ unsigned long _copy_to_user(void __user *to, const void *from, unsigned long n)
>  EXPORT_SYMBOL(_copy_to_user);
>  #endif
>  
> +void __cold uaccess_warn_without_mm(void)
> +{
> +	WARN_ON_ONCE(1);
> +}
> +EXPORT_SYMBOL(uaccess_warn_without_mm);
> +
>  /**
>   * check_zeroed_user: check if a userspace buffer only contains zero bytes
>   * @from: Source address, in userspace.

