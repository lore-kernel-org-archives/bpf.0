Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646068;
	b=yBwP3VYER+jEYGb5qJk9h+Q6aBqMNDyvYWYLQLL9vCmcPoJDFBBp4K8VVeXGI/i2E9dE
	 KN8V6DRrteFpS9C3hZOt5WJ8jWTpLVi/f7vzdXFZKa4PruUTxumx0/PaArE06ZZP+wmVK
	 WyDQhKQuJprI9wrB/KTBREMvZF8b+g/PNsF/JiwxOIurBa8x6i8YofWwUbIvdQNGbgw9B
	 iCEM2Fsw1m2Cinof4wZgl/YWBQazk8KNNditMIGHaN4N6N2FWIBokarnUcsmJapJlSryJ
	 ipTkztzcGOYwuMTdnDopQ9RQjqP05b+mazYKufvqpL8pBLBu1Zuo3hdfVJDY59HKIoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+ErTzW8EWdEwcdzEnfJOn3JvsleynEhVkt1LwljV4sU=;
	b=FG2Dx0CV+CH4ZsTJkGyeDTM0HP4gPXxJlC6P0NKfERMrdy4iUfnmPikWVR5GEvEONFJi
	 ktn5XRJEniETRD/f5ahxumRjyHBys+DaesRM9Lw7DS8GGCAfmmEnkC2Fa7lJHOrAsJFx3
	 le5yV+hXBa8P6wiuWL5+MbRvJPln3g8RGBUmV42NyxFcdBRvl6ebR7ehceR2YYdk0pfyU
	 ba+QJsQjB00FNEnEiv0zc9U6un6rdQknJQ76NJOvhyFXS3smp6LNnCIhzQXjj6EINi2eo
	 iS82aNTmJpgVm5tWXt9T2dElfJdpUF7Kwva63BIK014CKyIcgnKJlVprRwod1QKZUsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rEuN+V/P";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46193606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 15:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46193606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEuN+V/P
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so5808700f8f.3
        for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 07:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798646067; x=1799250867; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ErTzW8EWdEwcdzEnfJOn3JvsleynEhVkt1LwljV4sU=;
        b=rEuN+V/PdS61NQihcIDkKGcgCQ5Or0C427LNmfr/b6iPfcPXTL877yHQKCIir+Qn0E
         OiX1v3vKi3/IZJnu+P2tHEU19laaEWmlLJpjbMN4Bh6st31ukHukgr0qv1E/wGkYhwaH
         H85G3d5h+MTgi+PkWo90wAxFiltm9kJmbjNYClV7VRkfA0aeDFIV3v472/YQuZz1TTCX
         tRsw7p1vr7po0MMQThwvNWc+RxscpCLU0MmNrCIQMEtkuyFddAUKcgke6MmvNveOt/iC
         GTMEHHsyiztJQKlwwNnTFFEras7P34mNUaIiOZODxN+9EzkRr8g7KybngELdiiHrfqO0
         zWMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798646067; x=1799250867;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ErTzW8EWdEwcdzEnfJOn3JvsleynEhVkt1LwljV4sU=;
        b=mq4CC+d2Oc3iTbthQjc4kE+jWTrCpfuZXxB9jRuK7nbN8ef3vvBrraKHp6dPzW7K+w
         zwUrf1iKI2tduzD6fgGAwlUSU6ZYxjf0JbzCDbPt/xwjGFWB/frAMAmeO3SW98wLlOGG
         zXWa3+EKgmUITxBHlO+g7tHR46ewuING9gWdIpsnMmYX95Qmbmd/X5flGKouEyTE26nb
         uSvG1+exiyfw1faxcIWa91qw14YHDkGUHFyKgQkspcswxAc90WaL23gDDla1YP3eQ1pI
         0C5GEqUy+AA02SlEeTdzbcpVlTVP9y0A/7elhCqbxlXg7ZtSURLTYrNr4e+P0ECL5pG9
         obWw==
X-Gm-Message-State: AB4q+uGVJDMLVRi4fxNezdWtEXqQfTo0bH1YlCI3oaBOzN5yQdKihGeH
	T2Ew29eapxmkS1Uu0SK/fY56Z3dj9sX6yTNkUAZv0MNAuGnoztDkqAUx
X-Gm-Gg: AZFdTZeHjGKfdMvAIRqJIP6/XfN8p41sWSIjGB+FwzbYhXKPmS5uswOcCirghYmht4F
	/BFoIXYolxlcLbTt8bECbdC35yI1ht92vSGjk9ovPdvUw+swJbXEPlC6mDLnZhEp4OaqJcR2VuA
	fD15aMhmVfnXqzrgyIc4tSj82ZMJWXStDZdjZBwhBZqzsxXeyzIpn00t3/C/XjMhgrbSTud+4Yx
	ykebedTXxSDdxBOcB7vLILocuFMI3Oh8zS3k4h8RkHfOiMqqlR4jd7HjkzIMX3BdMmVWOvH6pD0
	l/SYMi5Uz8sEcP61hXSh/9oHBN6sMqDGVaEll36BOwIspKzFF2vWasrPNAoSL8SCpgau4I4GkLE
	geP1tfe4ddj7z5KNFVrmrrFOg8veuaVfF4dOggwdAtWGwAJahlV/XKjY0eyvpw/Me3urhZUymcg
	aqP1HTwNwBUFFZPzBpXH6JIRiwWL9cVgMxHVh6wZJ8O0NgqnvBB8udK4Bt+LWKyTSSag2L8Yg5V
	bGOeKcH0joQmZN+eCgnA1B6+ffYhiptQR/0PWpsNnuInijWfyKfigGPBU/Xv1gspAu/rqARVbcb
	UNvZVh/cX/AnAnyhIkpaWl1sflevv45jF/WTCcqaizjRGZl1UugjXWv7lFg=
X-Received: by 2002:a05:6000:2913:b0:4f1:5c06:76a5 with SMTP id ffacd0b85a97d-4f15c067bb7mr23443620f8f.19.1798646066409;
        Wed, 30 Dec 2026 07:54:26 -0800 (PST)
Received: from mail.gmail.com ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm48765630f8f.18.2026.12.30.07.54.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:54:25 -0800 (PST)
Date: Wed, 30 Dec 2026 16:06:39 +0000
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Swarn Priya <priya13swarn@gmail.com>
Cc: bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com,
	ast@kernel.org, daniel@iogearbox.net, martin.lau@linux.dev,
	memxor@gmail.com, song@kernel.org, yonghong.song@linux.dev,
	jolsa@kernel.org, ihor.solodrai@linux.dev, emil@etsalapatis.com,
	shuah@kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH bpf-next 2/2] selftests/bpf: Test jump tables in linked
 objects
Message-ID: <azUsD5wJ0Gwz4IGM@mail.gmail.com>
References: <20261225194432.406225-1-priya13swarn@gmail.com>
 <20261225194432.406225-3-priya13swarn@gmail.com>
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
In-Reply-To: <20261225194432.406225-3-priya13swarn@gmail.com>

On 26/12/25 11:44AM, Swarn Priya wrote:
> Link two files, each with a switch in a program and one in a subprogram
> in .text, and run the programs for every case of the switches. With
> clang 22 and later and -mcpu=v4 each switch becomes a jump table; without
> the previous patch the linked object fails to load with "invalid jump
> table value". When the compiler cannot emit indirect jumps the test is
> skipped.

LGTM with a few minor changes.

First, sashiko seems right (though nothing runs these tests in any
case as CI runs clang 21). But this will change in future, so I've
send a patch (with you in cc) to fix another test which will also
fail: bpf_gotox. You can use the is_gotox_supported() from that patch
to skip your subtest (of course, if it lands). See

  https://lore.kernel.org/bpf/20261230154516.153997-1-a.s.protopopov@gmail.com/

> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
> ---
>  tools/testing/selftests/bpf/Makefile.skel     |   4 +-
>  .../selftests/bpf/prog_tests/linked_gotox.c   |  64 ++++++++
>  .../selftests/bpf/progs/linked_gotox1.c       | 153 ++++++++++++++++++
>  .../selftests/bpf/progs/linked_gotox2.c       | 138 ++++++++++++++++
>  4 files changed, 358 insertions(+), 1 deletion(-)
>  create mode 100644 tools/testing/selftests/bpf/prog_tests/linked_gotox.c
>  create mode 100644 tools/testing/selftests/bpf/progs/linked_gotox1.c
>  create mode 100644 tools/testing/selftests/bpf/progs/linked_gotox2.c
> 
> diff --git a/tools/testing/selftests/bpf/Makefile.skel b/tools/testing/selftests/bpf/Makefile.skel
> index 84f12e9a008..8c9ef71c1e0 100644
> --- a/tools/testing/selftests/bpf/Makefile.skel
> +++ b/tools/testing/selftests/bpf/Makefile.skel
> @@ -29,7 +29,8 @@ LINKED_SKELS := test_static_linked.skel.h linked_funcs.skel.h		\
>  		test_usdt.skel.h tracing_multi.skel.h			\
>  		tracing_multi_module.skel.h				\
>  		tracing_multi_intersect.skel.h				\
> -		tracing_multi_session.skel.h
> +		tracing_multi_session.skel.h				\
> +		linked_gotox.skel.h
>  
>  LSKELS := fexit_sleep.c trace_printk.c trace_vprintk.c map_ptr_kern.c 	\
>  	core_kern.c core_kern_overflow.c test_ringbuf.c			\
> @@ -51,6 +52,7 @@ linked_funcs.skel.h-deps := linked_funcs1.bpf.o linked_funcs2.bpf.o
>  linked_vars.skel.h-deps := linked_vars1.bpf.o linked_vars2.bpf.o
>  linked_maps.skel.h-deps := linked_maps1.bpf.o linked_maps2.bpf.o
>  linked_arena.skel.h-deps := linked_arena1.bpf.o linked_arena2.bpf.o
> +linked_gotox.skel.h-deps := linked_gotox1.bpf.o linked_gotox2.bpf.o
>  # In the subskeleton case, we want the test_subskeleton_lib.subskel.h file
>  # but that's created as a side-effect of the skel.h generation.
>  test_subskeleton.skel.h-deps := test_subskeleton_lib2.bpf.o test_subskeleton_lib.bpf.o test_subskeleton.bpf.o
> diff --git a/tools/testing/selftests/bpf/prog_tests/linked_gotox.c b/tools/testing/selftests/bpf/prog_tests/linked_gotox.c
> new file mode 100644
> index 00000000000..09f84602011
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/linked_gotox.c
> @@ -0,0 +1,64 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +#include <test_progs.h>
> +#include "linked_gotox.skel.h"
> +
> +struct jt_ctx {
> +	__u64 x;
> +	__u64 y;
> +};
> +
> +/* What case x of switch n in progs/linked_gotox[12].c computes */
> +static __u64 expected(__u64 x, __u64 y, int n)
> +{
> +	if (x >= 16)
> +		return n;
> +	switch (x % 4) {
> +	case 0:
> +		return y * (x + 3 + n);
> +	case 1:
> +		return y ^ (0x11 * x + n);
> +	case 2:
> +		return y + 31 * x + n;
> +	default:
> +		return y << (x % 5 + n);
> +	}
> +}
> +
> +static void run(struct bpf_program *prog, struct jt_ctx *ctx)
> +{
> +	LIBBPF_OPTS(bpf_test_run_opts, topts,
> +		    .ctx_in = ctx,
> +		    .ctx_size_in = sizeof(*ctx),
> +	);
> +
> +	ASSERT_OK(bpf_prog_test_run_opts(bpf_program__fd(prog), &topts), "test_run");
> +}
> +
> +void test_linked_gotox(void)
> +{
> +	struct jt_ctx ctx = { .y = 0x1234 };
> +	struct linked_gotox *skel;
> +
> +	skel = linked_gotox__open_and_load();
> +	if (!ASSERT_OK_PTR(skel, "skel_open_and_load"))
> +		return;
> +
> +	if (skel->data->skip) {
> +		test__skip();
> +		goto out;
> +	}
> +
> +	for (ctx.x = 0; ctx.x <= 16; ctx.x++) {
> +		run(skel->progs.jt_prog1, &ctx);
> +		ASSERT_EQ(skel->bss->ret1, expected(ctx.x, ctx.y, 1), "ret1");
> +		run(skel->progs.jt_sub_prog1, &ctx);
> +		ASSERT_EQ(skel->bss->ret2, expected(ctx.x, ctx.y, 2), "ret2");
> +		run(skel->progs.jt_prog2, &ctx);
> +		ASSERT_EQ(skel->bss->ret3, expected(ctx.x, ctx.y, 3), "ret3");
> +		run(skel->progs.jt_sub_prog2, &ctx);
> +		ASSERT_EQ(skel->bss->ret4, expected(ctx.x, ctx.y, 4), "ret4");
> +	}
> +out:
> +	linked_gotox__destroy(skel);
> +}
> diff --git a/tools/testing/selftests/bpf/progs/linked_gotox1.c b/tools/testing/selftests/bpf/progs/linked_gotox1.c
> new file mode 100644
> index 00000000000..bd007b60986
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/linked_gotox1.c
> @@ -0,0 +1,153 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +#include "vmlinux.h"
> +#include <bpf/bpf_helpers.h>
> +
> +/*
> + * Each file has a switch in a program and one in a subprogram in .text. With
> + * clang >= 22 and -mcpu=v4 each becomes a jump table. When the two files are
> + * linked, the code of the second one comes after the code of the first one,
> + * so its jump tables have to be adjusted too.
> + */
> +
> +#ifdef __BPF_FEATURE_GOTOX
> +__u64 skip SEC(".data") = 0;
> +#else
> +__u64 skip = 1;
> +#endif
> +
> +__u64 ret1;
> +__u64 ret2;
> +
> +struct jt_ctx {
> +	__u64 x;
> +	__u64 y;
> +};
> +
> +static __noinline __u64 jt_sub1(__u64 x, __u64 y)
> +{
> +	__u64 r;
> +
> +	switch (x) {
> +	case 0:
> +		r = y * 5;
> +		break;
> +	case 1:
> +		r = y ^ 19;
> +		break;
> +	case 2:
> +		r = y + 64;
> +		break;
> +	case 3:
> +		r = y << 5;
> +		break;
> +	case 4:
> +		r = y * 9;
> +		break;
> +	case 5:
> +		r = y ^ 87;
> +		break;
> +	case 6:
> +		r = y + 188;
> +		break;
> +	case 7:
> +		r = y << 4;
> +		break;
> +	case 8:
> +		r = y * 13;
> +		break;
> +	case 9:
> +		r = y ^ 155;
> +		break;
> +	case 10:
> +		r = y + 312;
> +		break;
> +	case 11:
> +		r = y << 3;
> +		break;
> +	case 12:
> +		r = y * 17;
> +		break;
> +	case 13:
> +		r = y ^ 223;
> +		break;
> +	case 14:
> +		r = y + 436;
> +		break;
> +	case 15:
> +		r = y << 2;
> +		break;
> +	default:
> +		r = 2;
> +		break;
> +	}
> +	return r;
> +}
> +
> +SEC("syscall")
> +int jt_prog1(struct jt_ctx *ctx)
> +{
> +	switch (ctx->x) {
> +	case 0:
> +		ret1 = ctx->y * 4;
> +		break;
> +	case 1:
> +		ret1 = ctx->y ^ 18;
> +		break;
> +	case 2:
> +		ret1 = ctx->y + 63;
> +		break;
> +	case 3:
> +		ret1 = ctx->y << 4;
> +		break;
> +	case 4:
> +		ret1 = ctx->y * 8;
> +		break;
> +	case 5:
> +		ret1 = ctx->y ^ 86;
> +		break;
> +	case 6:
> +		ret1 = ctx->y + 187;
> +		break;
> +	case 7:
> +		ret1 = ctx->y << 3;
> +		break;
> +	case 8:
> +		ret1 = ctx->y * 12;
> +		break;
> +	case 9:
> +		ret1 = ctx->y ^ 154;
> +		break;
> +	case 10:
> +		ret1 = ctx->y + 311;
> +		break;
> +	case 11:
> +		ret1 = ctx->y << 2;
> +		break;
> +	case 12:
> +		ret1 = ctx->y * 16;
> +		break;
> +	case 13:
> +		ret1 = ctx->y ^ 222;
> +		break;
> +	case 14:
> +		ret1 = ctx->y + 435;
> +		break;
> +	case 15:
> +		ret1 = ctx->y << 1;
> +		break;
> +	default:
> +		ret1 = 1;
> +		break;
> +	}
> +	return 0;
> +}
> +
> +SEC("syscall")
> +int jt_sub_prog1(struct jt_ctx *ctx)
> +{
> +	ret2 = jt_sub1(ctx->x, ctx->y);
> +	return 0;
> +}
> +
> +char _license[] SEC("license") = "GPL";
> diff --git a/tools/testing/selftests/bpf/progs/linked_gotox2.c b/tools/testing/selftests/bpf/progs/linked_gotox2.c
> new file mode 100644
> index 00000000000..9846c2251ea
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/linked_gotox2.c
> @@ -0,0 +1,138 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +#include "vmlinux.h"
> +#include <bpf/bpf_helpers.h>
> +
> +__u64 ret3;
> +__u64 ret4;
> +
> +struct jt_ctx {
> +	__u64 x;
> +	__u64 y;
> +};
> +
> +static __noinline __u64 jt_sub2(__u64 x, __u64 y)
> +{
> +	__u64 r;
> +
> +	switch (x) {
> +	case 0:
> +		r = y * 7;
> +		break;
> +	case 1:
> +		r = y ^ 21;
> +		break;
> +	case 2:
> +		r = y + 66;
> +		break;
> +	case 3:
> +		r = y << 7;
> +		break;
> +	case 4:
> +		r = y * 11;
> +		break;
> +	case 5:
> +		r = y ^ 89;
> +		break;
> +	case 6:
> +		r = y + 190;
> +		break;
> +	case 7:
> +		r = y << 6;
> +		break;
> +	case 8:
> +		r = y * 15;
> +		break;
> +	case 9:
> +		r = y ^ 157;
> +		break;
> +	case 10:
> +		r = y + 314;
> +		break;
> +	case 11:
> +		r = y << 5;
> +		break;
> +	case 12:
> +		r = y * 19;
> +		break;
> +	case 13:
> +		r = y ^ 225;
> +		break;
> +	case 14:
> +		r = y + 438;
> +		break;
> +	case 15:
> +		r = y << 4;
> +		break;
> +	default:
> +		r = 4;
> +		break;
> +	}
> +	return r;
> +}
> +
> +SEC("syscall")
> +int jt_prog2(struct jt_ctx *ctx)
> +{
> +	switch (ctx->x) {
> +	case 0:
> +		ret3 = ctx->y * 6;
> +		break;
> +	case 1:
> +		ret3 = ctx->y ^ 20;
> +		break;
> +	case 2:
> +		ret3 = ctx->y + 65;
> +		break;
> +	case 3:
> +		ret3 = ctx->y << 6;
> +		break;
> +	case 4:
> +		ret3 = ctx->y * 10;
> +		break;
> +	case 5:
> +		ret3 = ctx->y ^ 88;
> +		break;
> +	case 6:
> +		ret3 = ctx->y + 189;
> +		break;
> +	case 7:
> +		ret3 = ctx->y << 5;
> +		break;
> +	case 8:
> +		ret3 = ctx->y * 14;
> +		break;
> +	case 9:
> +		ret3 = ctx->y ^ 156;
> +		break;
> +	case 10:
> +		ret3 = ctx->y + 313;
> +		break;
> +	case 11:
> +		ret3 = ctx->y << 4;
> +		break;
> +	case 12:
> +		ret3 = ctx->y * 18;
> +		break;
> +	case 13:
> +		ret3 = ctx->y ^ 224;
> +		break;
> +	case 14:
> +		ret3 = ctx->y + 437;
> +		break;
> +	case 15:
> +		ret3 = ctx->y << 3;
> +		break;
> +	default:
> +		ret3 = 3;
> +		break;
> +	}
> +	return 0;
> +}

All these switches occupy too much space. You have the expected() which
follows a pattern, reuse it in macros to define code.  Something along

#define CASE(ret, base, Y, random)
  // what you have in expected above:
  case base: ...
  case base+1: ...
  case base+2: ...
  case base+3: ...

#define SWITCH(ret, X, Y)
  switch(X) {
     CASE(ret, 0, Y, ...);
     CASE(ret, 4, Y, ...);
     CASE(ret, 8, Y, ...);
     CASE(ret, 12, Y, ...);
     default:
      ...
  }

then each function can use SWITCH() with proper parameters.

> +SEC("syscall")
> +int jt_sub_prog2(struct jt_ctx *ctx)
> +{
> +	ret4 = jt_sub2(ctx->x, ctx->y);
> +	return 0;
> +}
> -- 
> 2.53.0
