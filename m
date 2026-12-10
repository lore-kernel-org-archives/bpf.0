Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897201;
	b=i/elH9rnKiODwKD8XDclc0j9tzEHR3ebxlHkz9LKvUsd1Tb+NSP0NfgeJT3uxNxyGzUL
	 fFAKv+EiloADViKHuF3ja77vhA3sNGiXvP2+6Er1geiJPrbh5uHAdaLgZhEiR3wiZtjHR
	 yKP5UuV/4VtGivQOgbszHmcWlsScDJvKEi4dCUzo9N349xinLSfMBtBlAJE5d0imovf/v
	 edwcbOCg7htBE3i/auY4ZU10toZLsmG1EnRm2aUH6hfpa9b2N1NX3ZrC23B29eFDF7JcS
	 W9AIJv8VHOeZDBBQh9kSGK1KsubOA6p3ehxs/Ctdw4FmGVCIejvtpZIfeC/WYcyBi7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hmKEUNDPTdb1EieAkWxGv9jOoTA8mK8sIlOZbtuRmPM=;
	b=OKQeNMX/sE4RA5kch7uhA1fUmcsHyzGYaAu7WX9jZC2bbpfUPoHeEYkfQxH7jgiC1wJu
	 EjVCxpucZpzzwBh3i6Xe9friAGA5PkCXk7XNco3gWvX1C6Pwbdv/0Mmq4HTSfrQJsYBQY
	 OWXFcEuw587gZp5xrDPVDm8GraaW1xmHzJzx5qAkjSsnrB1XYlL8eOTLnKRGscy+0RVIS
	 HJfoIgWMlrStL1UeHu1dQFYT89az6OqlFjtt6lv/XknBq5xUtc7J4sVfvQ6NnImKkQm/x
	 S+wkkw6F4Yh0XLe8jMBZ9zz4zYVGjU9+dh8IZKPjmCminrrj8WaL0NXGUrj9lZW2onA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0G9dX7d1;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A0B606A6B4
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 10:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A0B606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0G9dX7d1
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so12012275e9.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 02:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897198; x=1797501998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hmKEUNDPTdb1EieAkWxGv9jOoTA8mK8sIlOZbtuRmPM=;
        b=0G9dX7d1xHJ50xgWYLVfNK7Jb2Eb6LcivkmZGRbpAsMQq6RlzsJP8h8im7fJOPWeVM
         GVVgUhcZH183r3dbqFWHFYgHBIfywJYxMUUBpTFu+JpNE0yMPjX1nkwueN75oTd7j2Zt
         SumFEMQsiVDy5vWdkJRHf4To4FLP8EydhAS130+fLzlTV91P0mg/5Y973A2g4lNSSAZk
         Aju7PfDiGeLGE8K7XhN35K0c8cmX9n/nLbowejizBYAczAfZVscF1jmBYrtCtdDFHH5z
         jRX7fTSXDrQgQ4Kqb+xi+0E2oxUoKwfoA9DmuvIolFAT0CZ2lDhMB46HjqcY4NVmZdB4
         23mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897198; x=1797501998;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hmKEUNDPTdb1EieAkWxGv9jOoTA8mK8sIlOZbtuRmPM=;
        b=T6hePbYHCIGGfVv0Jhsm6BUhCrMf8cOHOvx2ivSeS9t8KUmVYZh6ZFMC/uBC6Y+yoF
         wjrtDECF7+PJbyYSjQvlbU1BzbeMnpJxFfmWeTxQi8j17WOuAj6mIRJXb2ZyJSQtlhht
         tJY7i7wVuqNx1yZHZ+Rch8TivEtpKxQCI+U/Ld+Brr+xt3wHOccQG9eq7xjjl4fMj8iW
         ughMB23Lj12ID5y2sz5GuB/bVJCv3oRI8zZncnkaEersR4upzp1BFnUYIUUE+bBs2EKV
         ft5bXo00isZ5P0hOWUPs8Q5X6KDPPmfQR2ShaZYFnWc7bo2wkmpZUimTLqZqgQlspUFd
         qNCg==
X-Forwarded-Encrypted: i=1; AL+hErF4toU9ZAmPAj4lZq6lAF/NuUfYNEzWUff8fzrhCGp9HTZZtDy00AGvP+3POYN7TJ8jA3E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pQwEcnM/S7CmTzzB0IM6JW10vf4KQUzx21npyTA+uH8PuuGTd
	WM2A4b6lMjAmpLvA48Q9v56lG8a8G2XpOGi6lFA0aCoZETaMqbhy+PtJ
X-Gm-Gg: AZFdTZeGdixy7c6eE2/5bk9dA3ainNVdoRbQR1InsAIZs/xsMtCebPsMw5hesDj4Gg4
	uTYAlqr5r6x64d2yQx5h/w2D7YjXphwNWfYZvbOtnilLR8vpLE1HT8k5aPTavOBgru6JUNX7QRM
	jeL/DPo2gzOWEG74bCXWF85sDhbOlXgYrlCT3VBeS1aqAeXsmDP1DPpCjWe/M1fUEEptxFDXz70
	CQPFjF5lnBiOaXK1qrhudDGGsulXfYH06SlIVmaE7w5DJPEtv6rSPbvUXPAdBIAqAtbP9dnd2Qd
	eTSeJDdnpMry40nks4Izo+NatnYN0r2lNl5IlA02AALsyFZtU7NtKM1Ie9WIXkchq8yTwJAt/sR
	NdK+7Yv5KXsY177N5aXJDvh4mRN6Cd2PEx1iqiqPtTEKo658ahXqci2pJI693M21t5drUGYY8m5
	18OK8O6gMwHTs1/70QlH2PhyN/I0JfVrQ4pQACY6eRvdnuDYnu/dGRzo/tcoQ+5ypykmdQjMVYi
	4M3Grh1ZpCaEhFUgHb22q3A18PnaMvRPCr3JQ8kQjvPTyefvmYdCXJhapxHV/2hvHcVvhc1aYiL
	x4/GFQgq0DwCwgNmHr346tqXibKpn66ldu5Gk3LvqV/GaO9ILUliPisr30QfOi0vWGwuN2rUM6g
	TbstFOoHefkY=
X-Received: by 2002:a05:600c:1d28:b0:4bb:e92c:f0ec with SMTP id 5b1f17b1804b1-4bc0ed26b15mr91429975e9.19.1796897198166;
        Thu, 10 Dec 2026 02:06:38 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm40366895e9.13.2026.12.10.02.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:06:37 -0800 (PST)
Date: Thu, 10 Dec 2026 10:06:36 +0000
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
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
Message-ID: <20261210100636.08ecfdc4@pumpkin>
In-Reply-To: <20261209163830.476066-8-jthoughton@google.com>
References: <20261209163830.476066-1-jthoughton@google.com>
	<20261209163830.476066-8-jthoughton@google.com>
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

On Wed,  9 Dec 2026 16:38:27 +0000
James Houghton <jthoughton@google.com> wrote:

> Accessing user memory from a task that has no mm is always a bug. This
> can happen from a kernel thread that is not using kthread_use_mm(), or
> from a task that has already gone through exit_mm() (e.g. when the last
> reference to a file is dropped from task_work at exit). KVM has had
> bugs of exactly this kind, and other drivers may have them too.
> 
> Such an access does not reliably fail. The user portion of the address
> space belongs to whatever mm happens to be lazily loaded, if any. If
> the access faults, the fault handler refuses to handle it and the copy
> fails, but if the page is already mapped, the copy silently reads or
> writes another task's memory.
> 
> Add uaccess_without_mm(), which warns and returns true when current->mm
> is NULL, and uaccess_should_fail(), which combines it with the existing
> should_fail_usercopy() fault injection check. Use uaccess_should_fail()
> in place of every should_fail_usercopy() call in the user copy helpers.
> The copy is then refused as if it had failed, so no access to user
> memory takes place.
> 
> This covers copy_{to,from}_user() on all architectures, including with
> masked user access, the user-backed iov_iter copies and
> strncpy_from_user(). It also covers the unchecked
> __copy_{to,from}_user() and __copy_to_user_inatomic(), which rely on an
> access_ok() done beforehand, possibly from a different context: e.g.
> KVM checks a guest's memory slots when they are set up, and then
> accesses them from whichever task happens to run the vCPU, or to tear
> down the VM.

These look like hot paths that really don't want all the extra memory
accesses and conditionals.
Remember should_fail_usercopy() is almost always compiled out so
can be ignored.

I'm sure you can do static analysis to locate all the places where
copies can be done that aren't always in the context of expected
user process.

David

> 
> __copy_from_user_inatomic() never called should_fail_usercopy(), so only
> add the NULL mm check there, rather than start injecting failures that
> some of its callers don't expect, e.g. __wp_page_copy_user() warns if
> the copy fails twice.
> 
> These checks are only added where a whole copy is done anyway, so they
> don't affect the cost of access_ok(), get_user()/put_user() or masked
> user accesses.
> 
> The user nofault helpers fail quietly without an mm (see the previous
> patch), before getting to these checks, and the generic user stack
> unwinding entry points (perf_callchain(), get_perf_callchain() and
> stack_trace_save_user()) only unwind the user stack of a user task with
> an mm, so neither is affected. copy_to_user_iter_nofault() keeps calling
> should_fail_usercopy() for the same reason.
> 
> Signed-off-by: James Houghton <jthoughton@google.com>
> ---
>  include/linux/uaccess.h | 41 ++++++++++++++++++++++++++++++++++++-----
>  lib/iov_iter.c          |  4 ++--
>  lib/strncpy_from_user.c |  2 +-
>  3 files changed, 39 insertions(+), 8 deletions(-)
> 
> diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> index 67cdb0a4f583..067f919e4732 100644
> --- a/include/linux/uaccess.h
> +++ b/include/linux/uaccess.h
> @@ -9,6 +9,35 @@
>  #include <linux/nospec.h>
>  #include <linux/sched.h>
>  #include <linux/ucopysize.h>
> +/*
> + * Return true, and warn, if the current task has no mm, in which case user
> + * memory must not be accessed.
> + *
> + * Accessing user memory without an mm (e.g. from a kernel thread that is not
> + * using kthread_use_mm(), or from a task that has already gone through
> + * exit_mm()) is always a bug: the user portion of the address space belongs to
> + * whatever mm happens to be lazily loaded, if any, so the access could
> + * silently hit another task's memory.
> + *
> + * Note that this only catches a missing mm. It cannot catch a valid mm that
> + * isn't the one the caller expects, e.g. when a file's release or ioctl
> + * handlers run in a different process than the one that created it. Code
> + * that keeps user addresses belonging to a specific mm must check
> + * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
> + */
> +static __always_inline bool uaccess_without_mm(void)
> +{
> +	return WARN_ON_ONCE(!current->mm);
> +}
> +
> +/*
> + * Return true if a user copy must not be attempted, either because the
> + * current task has no mm, or because a failure is being injected.
> + */
> +static __always_inline bool uaccess_should_fail(void)
> +{
> +	return uaccess_without_mm() || should_fail_usercopy();
> +}
>  
>  #include <asm/uaccess.h>
>  
> @@ -100,6 +129,8 @@ __copy_from_user_inatomic(void *to, const void __user *from, unsigned long n)
>  {
>  	unsigned long res;
>  
> +	if (uaccess_without_mm())
> +		return n;
>  	instrument_copy_from_user_before(to, from, n);
>  	check_object_size(to, n, false);
>  	res = raw_copy_from_user(to, from, n);
> @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
>  
>  	might_fault();
>  	instrument_copy_from_user_before(to, from, n);
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return n;
>  	check_object_size(to, n, false);
>  	res = raw_copy_from_user(to, from, n);
> @@ -138,7 +169,7 @@ __copy_from_user(void *to, const void __user *from, unsigned long n)
>  static __always_inline __must_check unsigned long
>  __copy_to_user_inatomic(void __user *to, const void *from, unsigned long n)
>  {
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return n;
>  	instrument_copy_to_user(to, from, n);
>  	check_object_size(from, n, true);
> @@ -149,7 +180,7 @@ static __always_inline __must_check unsigned long
>  __copy_to_user(void __user *to, const void *from, unsigned long n)
>  {
>  	might_fault();
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return n;
>  	instrument_copy_to_user(to, from, n);
>  	check_object_size(from, n, true);
> @@ -167,7 +198,7 @@ _inline_copy_from_user(void *to, const void __user *from, unsigned long n)
>  {
>  	unsigned long res = n;
>  	might_fault();
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		goto fail;
>  	if (can_do_masked_user_access())
>  		from = mask_user_address(from);
> @@ -195,7 +226,7 @@ static inline __must_check unsigned long
>  _inline_copy_to_user(void __user *to, const void *from, unsigned long n)
>  {
>  	might_fault();
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return n;
>  	if (access_ok(to, n)) {
>  		instrument_copy_to_user(to, from, n);
> diff --git a/lib/iov_iter.c b/lib/iov_iter.c
> index af005ef5cb82..61055cce3f42 100644
> --- a/lib/iov_iter.c
> +++ b/lib/iov_iter.c
> @@ -17,7 +17,7 @@ static __always_inline
>  size_t copy_to_user_iter(void __user *iter_to, size_t progress,
>  			 size_t len, void *from, void *priv2)
>  {
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return len;
>  	if (access_ok(iter_to, len)) {
>  		from += progress;
> @@ -47,7 +47,7 @@ size_t copy_from_user_iter(void __user *iter_from, size_t progress,
>  {
>  	size_t res = len;
>  
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return len;
>  	if (can_do_masked_user_access()) {
>  		iter_from = mask_user_address(iter_from);
> diff --git a/lib/strncpy_from_user.c b/lib/strncpy_from_user.c
> index 5bb752ff7c61..565b3125e752 100644
> --- a/lib/strncpy_from_user.c
> +++ b/lib/strncpy_from_user.c
> @@ -115,7 +115,7 @@ long strncpy_from_user(char *dst, const char __user *src, long count)
>  	unsigned long max_addr, src_addr;
>  
>  	might_fault();
> -	if (should_fail_usercopy())
> +	if (uaccess_should_fail())
>  		return -EFAULT;
>  	if (unlikely(count <= 0))
>  		return 0;

