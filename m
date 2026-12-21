Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897105;
	b=40ZFjxxUombo3iLgtXoTguvhvyNTtvaNAT9VEe7aKG1SQbXMHW0aYh822ewXUksSovFG
	 BDKKdKdxh/e61jzZfCtDAPPAPm81IAThsqH/JmxRBsw/I44LCw193vICB/StBhv3ghadt
	 2uLIf3RXmkTWX6R/wIVM7FLEJ+7zLhzneP/EJ18mgRuZ3ejY+lJG0pLw8BHSomsJmPZUV
	 5lytH7KCD8SD7ZAqRdHMZuZnxJl82O0PPa/D+a420xFbNzq6UPooCHGbsGgr1KKM5I0SF
	 S/gqbN3lKEv0qVxoIoULV5EQ3PX5mbMTd4O6mJYC1sArgWelsk/oFVO09yk/MslA4Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897105;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=86wVU54Mnv/hlgpuWiWDkjKtgGEGqklzQAZxr5E2U9w=;
	b=wSlyqd0DEv5DGeTQ87xK8x5MKI8Ujk4qFEdiwFfDxBLL5sChv2tHOB2GWE6lXWSynlHv
	 4pQAszRshGbpeyn5tbLp3811cjKwhowCtOwjsHRaHN+vTDjjZ81wo46WEWtAX767hbqY3
	 he/oCQx3kG2nsJA1pNdK2wAbLVSln/V4GUFplXxjWBWFqVaS/j5bF/T48ULTq85PZb+/q
	 h3XlBq1RLQ3pMMu53577o7i7jUQBuBF6RIjy76mqKPpkjf56o+Q/WEQktPi6B+V3LEhLj
	 r/Y8n9RYbfIXITpvspfpUVCFF1stGaFDbNrGqiV8rMnwa+R3nnRM95VP9N+v3StwfFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCIS4owG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E413606A334;
	Mon, 21 Dec 2026 23:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCIS4owG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FC4A1F000DA;
	Mon, 21 Dec 2026 23:51:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897105;
	bh=86wVU54Mnv/hlgpuWiWDkjKtgGEGqklzQAZxr5E2U9w=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=XCIS4owGFrbrbIo/v7PHYS7ZRVri+djREV/LdNH5jxFsl6nZcS5+GYVt4hf3PGguS
	 Ll//SBzA5N9DtIEDRASuuN0hfNxOmfQk3fgHrOT+k8YWTnbMta2BAy/GvdAFVUnZwL
	 G+K2IluWDpK19kbNu/KeLSOVAl/Boeu1Dwm2f+g2UyIRLSeCcBWSshFMgIey96lssB
	 fJzoAqZwmXImmG3ISLI4a4EiUBTkYD+G22Gu/882E9jzZS77uxdHXH7AlKKA4RwmJH
	 tXK3lKiQArwL2MEebqI7RVNAt4K7+zBPF4gm9TcwZA6XJASIPJEa/hTFycf8vh4OxU
	 zlk6zteF+KmQw==
Content-Type: multipart/mixed; boundary="===============7551866461004793299=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <98c540c37b89ecb7c9a73b6e4a7b56996788a90a3d0d7d0f3a5fe139be64d368@mail.kernel.org>
In-Reply-To: <20261221231643.4148390-7-priya13swarn@gmail.com>
References: <20261221231643.4148390-7-priya13swarn@gmail.com>
Subject: Re: [PATCH bpf-next 6/6] selftests/bpf: Test ranges of callbacks, ctx fields, rodata and stack
From: bot+bpf-ci@kernel.org
To: priya13swarn@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,sdf@fomichev.me,netdev@vger.kernel.org,davem@davemloft.net,edumazet@kernel.org,kuba@kernel.org,pabeni@redhat.com,horms@kernel.org,shuah@kernel.org,linux-kselftest@vger.kernel.org,priya13swarn@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon, 21 Dec 2026 23:51:42 +0000 (UTC)

--===============7551866461004793299==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Test ranges of callbacks, ctx fields, rodata and stack

TL;DR: Test issue: the new near-miss selftests only fail as expected if their
tables are last in .bss. Other compiler layouts, such as GCC's, could make
them load and fail. Dedicated sections are suggested.

> diff --git a/tools/testing/selftests/bpf/progs/verifier_const.c b/tools/testing/selftests/bpf/progs/verifier_const.c
> --- a/tools/testing/selftests/bpf/progs/verifier_const.c
> +++ b/tools/testing/selftests/bpf/progs/verifier_const.c

[ ... ]

> +__u8 table_64[64];
> +

[ ... ]

> +SEC("tc/ingress")
> +__description("rodata: read at a variable offset, one entry too large")
> +__failure __msg("invalid access to map value")
> +int rodata_var_off_large_entry(struct __sk_buff *skb)
> +{
> +	return table_64[entry_64[skb->len & 15]];
> +}

This isn't a bug, but the near-miss tests only get rejected if the table is
the last object in its .bss map value.  Here table_64[64] is one past the
table, and it is out of bounds only because nothing follows table_64 in
.bss.

The same file has "long bar;" in .bss.  If table_64 is placed before bar,
table_64[64] lands inside bar, the program loads, and this __failure test
fails.

The same layout dependence exists in the other new tests:

verifier_iterating_callbacks.c:
    __u8 loop_table[64];

loop_index_past_table (bpf_loop(65, ...)) and array_key_past_table read
loop_table[64].  loop_table shares .bss with tmp_var, zero and arr[ARR_SZ].
If loop_table comes before arr, that byte belongs to arr.

verifier_ctx_rewritten.c:
    __u8 ctx_table_8[8];
    __u8 ctx_table_2[2];

ctx_pkt_type_past_table reads ctx_table_2[0..7], which stays inside the
10-byte value if ctx_table_2 is placed first.

With clang the order is correct today.  Does GCC (which builds these progs
in the test_progs-bpf_gcc job) emit file-scope variables in reverse order
at -O2?  If so, these four subtests would fail there.

Other tests in this file already use a dedicated section when a test reads
out of bounds, for example:

    char buf[10] SEC(".data.buf");

Would giving loop_table, table_64 and ctx_table_2 their own sections make
these tests independent of compiler layout?  It would also allow matching
an exact message such as "value_size=64 off=64 size=1" instead of the bare
"invalid access to map value".


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50924760826
--===============7551866461004793299==--
