Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797907557;
	b=rB8zZCTIgDxwKhOTeyb2AEwgaLsdNkX6ANvhpaegaRQFTfLRGerRcQvDtbGK+gGy4E8V
	 HCh8Ma2o+nqcHoa3IlUNbIf0/dy2CI/JNSpgzRYI/vPRBkNwcIBQ83/fDvBZ73+s3+sff
	 zjvtAFm4oN1UsZ992eYB94F+n9zRALTxWC3TgwAnXjmpJN2+p3DeA08F54pFVVXApemMd
	 O84lowncfWqvnVEbOgTMF991Riq5RhEOcYg/LHvSvG4IAnKHLDQXUVgs4zRmCZQqhTTOA
	 h5fmwStPzYNgXHYvpqY7Omz6c/+fLv4FIZJr6RjNT6/sv6v4qKix8iZnbT4jVyS7KNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ASktV7g/YIc1tQgglbPfeIZkIoRNMQro0qwD7oHBTfA=;
	b=bWqUwrTem/+D9gUrRXTanvVI9I9JGAg23+9fGiLKCWoRe5Z2WmCfNWJpfh0Wdh5hm6o9
	 RCWI8yNtiDLE9kSp89m8ebZpP9rLfMVpNJdwDJRMlIxFfEiqHqRUZwkp3nFRWis8aojaY
	 qawzpu1pWBhqdYkadaASGnbOuwBlvbh1HiD1qXeeAUeuUckbj9mKIlt+Sh4CzQLHsNtFt
	 tnENcG44b5dZS7b3IlWr/nZD9INDe9FyrJXkMphPsQbU17weGHCpztx6TW8orpwq9e0Re
	 Hl8Zuf4lf0KzxWJgS2vGhybofNu6UZ9rFR0zyfeD9C9VViEewdlgrK9zHHNnkeYBo7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/NG50fk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EE7606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 02:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3EE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/NG50fk
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-48e94879f02so131286fac.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 18:45:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797907556; cv=none;
        d=google.com; s=arc-20260327;
        b=sM1heIvfjeieiLZ7CKtBHAeXWyykHsCwOlR6PYo+qN12Z9kl2u8y1wHnCU9lDUC4iW
         ORbZ2Icc+2W2EXqiWDhGjZ/tzQJxOgVZwGxCYGa9IlzORJ/oqGNuk5QyZRyoNYlvRnuJ
         NZPqMZl7kmuNFqQs5elD4fqDvrNKwCwF2v2Yx9Py+Sjm/XdhffFPFQU+WT9aShERuiBd
         h9TJhYOqZe2MEYgWv00bgvg8uYvjf0islPQERu4yYiyE7j6VCjR7xWkYKvXjY9S7I9ZU
         3wwI6wWiyaTRBILgN/xNu0ebKOCCh5FI276kPokHRUWP4HHpEAX+mFNYsNR437VOYyQA
         mnKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ASktV7g/YIc1tQgglbPfeIZkIoRNMQro0qwD7oHBTfA=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=czmWulmUCqrEzNIcWBc9x5ge7Fy2bA41qP3qSfp9RQNq/z5GT5hq5Br5RjzJHh6cgb
         K84ULk3I93xwC8F4tANYhaJgevr0GQN0KNXgWQZotub5AT8HWEkpOTuBFomT6bKLPEKr
         kVxXICnt9JM4id6RWXWTZ2Kr4zUQ0vwpwYMWWIiMpvQVztjGznQuPsE7K7vlbbzUo4yy
         ZMNoEAdSjvNMSbZHr+NvuWubeBy05qfeA6pn8NTVH8bzkLBH33yU9dTe+H/smWA+LjPr
         1bH5cbK+zRsaGxGgdqMG0/7ba9iyYqJXL0PKFARVqa8vw9y5WHQWME3bWgcIuhlZwnxU
         CkxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907556; x=1798512356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ASktV7g/YIc1tQgglbPfeIZkIoRNMQro0qwD7oHBTfA=;
        b=s/NG50fkjJIbC90Sgwr9LNpTTv//ejPhDQgD8b2JcSCACExrqV4l56XoQUdl3Uzr4X
         twh3M+fwMgOjILFpx3uMDc+daMN7byY9H5qKUIZjgcUhx29qLiNMvltUKCubny7f1Ude
         2K363lD4r5/FWwO/kJcKDOX06Y/sLvKYswAFxNpiFFzN+P47P6wNCbspqo4TezTDra6A
         V/iHI5hlx8HR4o9696UWkaYdIMNkfFtwKVGGsCJ+S3ez9DK43zKceemsCEFAT9mYd8Ik
         nhScnawj+b1EoIoBcxdl0/va63U+XiRJdVRlVPT+5L4sg6xshjcI8e82nv0opdwhwQqC
         BQEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907556; x=1798512356;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ASktV7g/YIc1tQgglbPfeIZkIoRNMQro0qwD7oHBTfA=;
        b=yNGfpp/fFkxKE2axfo57xiR0GfL/4SE5/GLTGWhEYoWOAqllYolkPHjoG3QqU8gkR1
         Py5vx2097p4f+wDxRMfnckz4R9/l/eKutnoYKMvtxUhLu1wZGzhjxX1q/lOM7DvOPb6Q
         xSYKDRNnlBE5RMRfgyuWmWCOgii5wczLIgiSDYWvI0mZMwUAlrd+pTFyjSd8K6E7wQJk
         D5TWd3Plmea9kOFuFvbdV2VqzAwkCZFDpuA6VXpbgbLrc510n5GDB8qPod9RMAADPmP4
         PAzfz8N/LBaGDlHsdciDV4PgJC9u3eMaRzA4qullWpwlTxwYQLKaYYlYNLzia4rO00zO
         1e9Q==
X-Gm-Message-State: AB4q+uFn1UBTAv0LuwhB3+QbVoTePlviSRVsOKf+DKtguX38WLEq6gdg
	uvLRZDgo1N2XWoBD3FXE9v/0ND5P2nr7LpjgzZfVl8hjg/BQhvV/Rg5HJNVW3nYm8MdCF+YzvR3
	kB7CD0WOPephaytgHksS7HeWTZd9kz5c=
X-Gm-Gg: AZFdTZf+QIl7YJEAi7N6ahqA0YVw0cK8lCOQh80ZNL8Fm0P73ecNi1wno1wR8zaSgLz
	RtLEjap8YdQW9YhebDWbKUHXVBtK2u/wbDRn8oa01RNO4KjpeeblKs6UObU3MBmaBsu0usdnySO
	9MKaIPfRit3+T9J2LYYTJlAXJJnDS3TtRuEjL5hboUjJ4aHytDZPdrxXArrEGGnJBDFxAk3bK3n
	hK020NKc9m15eRC0URLbKS2s+1laBrCFIqFKWfjzvUhzQgThZyaYbU7LfOHfCEvPt/3QebD0Anl
	7PDtpm+zX2C0ohPMySKnFN59LTtTyED2Qm1FHfHA3k1ScUKp97+S8zgpq4FhbXkzSkRL4QW9QQn
	6Xu/PWvycHOfquPSaum1Y8RyeUQxHJ5y8KjbP5e1JLvoBk4FPGb305E1PpHyJy69Y7iuhhcwKQ2
	5ug3sko5bGPP4xUQ==
X-Received: by 2002:a05:6808:1905:b0:4d6:90f3:74b2 with SMTP id
 5614622812f47-5899e1b9d54mr583235b6e.50.1797907555741; Mon, 21 Dec 2026
 18:45:55 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222015417.4167978-1-priya13swarn@gmail.com>
 <20261222015417.4167978-7-priya13swarn@gmail.com> <sashiko-outbox-283618@kernel.org>
In-Reply-To: <sashiko-outbox-283618@kernel.org>
From: Swarn Priya <priya13swarn@gmail.com>
Date: Mon, 21 Dec 2026 18:45:44 -0800
X-Gm-Features: Aa3M54o2ZGQO1ujN7KBdYtwMF8imR5EXTrMb7Vy-tt2NzjXS_5gllcMUN-708Fs
Message-ID: <CALwH25RhNn3CaQ0DNv8S+L+cF7yUBefSf2AUpRkUouWS25OBdQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2 6/6] selftests/bpf: Test ranges of callbacks,
 ctx fields, rodata and stack
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks, you are right: where bpf_jit_bypass_spec_v1() is true, as on
LoongArch, the CAP_BPF runs get the ranges too and these five subtests
would fail. v3 wraps the __caps_unpriv(CAP_BPF) __failure_unpriv
annotations in #ifdef SPEC_V1, as verifier_passes.c does for
string_at_index(). I will wait for the CI and other comments before
sending v3.

Thanks,
Swarn


On Mon, Dec 21, 2026 at 6:15=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/bpf: missing SPEC_V1 guard on unpriv Spectre v1
>   failure subtests
> --
>
> commit 36ac45f175517f6970ba0e4ac7c1cfebe9fb9a01
> Author: Swarn Priya <priya13swarn@gmail.com>
>
> selftests/bpf: Test ranges of callbacks, ctx fields, rodata and stack
>
> This commit adds verifier selftests covering range tracking for callback
> indices and array map keys, rewritten context fields, rodata lookups, and
> variable-offset stack reads.  Five socket tests also expect rejection whe=
n
> run with CAP_BPF and without CAP_PERFMON.
>
> > diff --git a/tools/testing/selftests/bpf/progs/verifier_const.c b/tools=
/testing/selftests/bpf/progs/verifier_const.c
> > index e118dbb768bfc..6a54a2ef57361 100644
> > --- a/tools/testing/selftests/bpf/progs/verifier_const.c
> > +++ b/tools/testing/selftests/bpf/progs/verifier_const.c
> > @@ -95,4 +95,32 @@ int BPF_PROG(bprm, struct linux_binprm *bprm)
>
> [ ... ]
>
> > +SEC("socket")
> > +__description("rodata: read at a variable offset gets the range of the=
 entries")
> > +__success
> > +__caps_unpriv(CAP_BPF) __failure_unpriv
> > +__msg_unpriv("invalid access to map value, value_size=3D64 off=3D255 s=
ize=3D1")
> > +int rodata_var_off_range(struct __sk_buff *skb)
> > +{
> > +     return table_64[entries_below_64[skb->len & 15]];
> > +}
>
> [Severity: Medium]
> Will these CAP_BPF unprivileged subtests fail on architectures where
> bpf_jit_bypass_spec_v1() returns true?
>
> bpf_bypass_spec_v1() returns true whenever bpf_jit_bypass_spec_v1() does,
> even without CAP_PERFMON.  On LoongArch, bpf_jit_bypass_spec_v1() always
> returns true, while can_execute_unpriv() still runs CAP_BPF @unpriv
> subtests under default CONFIG_CPU_MITIGATIONS=3Dy.
>
> With env->bypass_spec_v1 still enabled, rodata_var_off_range() loads and
> test_progs fails with unexpected_load_success.  The same applies to
> ctx_pkt_type_range(), ctx_vlan_present_range(), loop_index_below_nr_loops=
(),
> and array_key_below_max_entries().
>
> Wrapping these __caps_unpriv(CAP_BPF) __failure_unpriv annotations in
> #ifdef SPEC_V1, as in verifier_passes.c:string_at_index(), would restrict
> them to architectures where Spectre v1 verifier mitigations are active.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222015417.41=
67978-1-priya13swarn@gmail.com?part=3D6
