Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881976;
	b=iJOfE16JVpqH9B2LdcfB/DcX/SdAOIlF7fAqmkPrkvO4FOKww7EinwUMNizz8DewoIbX
	 LFOMFfwmx4xHwMCmARehdOwc194jmVhbmgNdIWYwNizk2EgSQWLHCltJEUWkIFPCLsaM2
	 8wmWetpz6fKhmSYGZPDRq1M25zQ/mUbPZ0WyrZ7Pvi0CY0uWufMpDYIVoHEoHln+nFDyi
	 tzRiQjUl+ODX4WOaP7PPrFobCSVyQOP/Ts0VcF/ymKO0EMZ1GAhzR0zQLKFHazPwDho8x
	 GVUhAjnQtzErIcNXF9Z9iro3eDBH8cHmadqQ0G2L7G0BcpYCjlCYQXlyNyWMYrsd7JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881976;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=X5zxHxWM76+BVtV9m98VIW3wwsjIwI6Z4tf2NXjEhrA=;
	b=E+yVty+mDFmRAX+LOU5HjydItUGtwSuMzykRzPoTjIbVNZy9zgnwh59sozSTnlQebjy9
	 us4BFIVGj52+2tKrDBQFo82aftPEWxpdUnsNG+V2fVu/4vBhxaUmfT4t0+jPhRNZdgn9J
	 24LDStoex2trr/1AbElNMhWdFM0PjFVf2ovfU5SNW7uxMpTMoqHEz0GPvXEtpUYgYh49F
	 kBIbybmxJSfcEImhpbOc69M/nVKChWBvrYcsLFgB3O1jncHNrxotbwsoOyoUCiPB14ZC7
	 ZDfJyiDSKAuAx4Hamvt51N2aRXDIIhiRGjR1tkX3ZLcVLq5bhPgmButeqXyp2znOpqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrGShTui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8B5606A31A;
	Thu, 10 Dec 2026 05:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrGShTui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F2371F0092B;
	Thu, 10 Dec 2026 05:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796881976;
	bh=X5zxHxWM76+BVtV9m98VIW3wwsjIwI6Z4tf2NXjEhrA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=nrGShTuiDTuT8jNU4n94J101e2WFkBLDLx82F0ufpNMmC1R9RZ12K9IaTyOF+7w2I
	 Z0i2ut9KVNGP5pEWQum3G8rYw5UAsY/TTJmHOYHBeoGGI3xFNc/u6L3uEjCkpxM6v1
	 7MvjyWJX6exlg8OfbxDOVi1nFlxGLr63zAeDstTaa5Po+nUVVyjF99HvMPr+gA7w+E
	 4ZkUSA3HErGBvhqhWBpZiYdzJo8Z2+sU5jfJGwXnj53iNvAxS847IOvq+olfXFFs+r
	 qMIpsFHydsZ7pLfW2ahEdo5Kz1L0q1Kt6KlbiHZRSOD1t+TpVkb6x7Ej3V0cGU2A37
	 K30R9wzMISUqg==
Content-Type: multipart/mixed; boundary="===============6525563875043559998=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <8d1b49c3ecfbe792c0c2eda4a046f61182e0f1f6835c5861732a62913c3d3b1f@mail.kernel.org>
In-Reply-To: <20261210052021.119122-5-mehmetozkal12@gmail.com>
References: <20261210052021.119122-5-mehmetozkal12@gmail.com>
Subject: Re: [PATCH bpf-next 4/4] selftests/bpf: Test libbpf on invalid BTF
From: bot+bpf-ci@kernel.org
To: mehmetozkal12@gmail.com,bpf@vger.kernel.org
Cc: andrii@kernel.org,eddyz87@gmail.com,ihor.solodrai@linux.dev,ast@kernel.org,daniel@iogearbox.net,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,shuah@kernel.org,linux-kselftest@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 10 Dec 2026 05:52:56 +0000 (UTC)

--===============6525563875043559998==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Test libbpf on invalid BTF

TL;DR: Commit message only: the claim that btf__add_*() refuses these types,
so raw bytes are needed, seems true only for the size 0 INT subtest. The other
two use raw bytes to exercise btf__new() validation.

> selftests/bpf: Test libbpf on invalid BTF
>
> Add a btf_invalid test with three subtests for the previous patches:
>
> - func_proto_ret_type: BTF with a FUNC_PROTO whose return type ID does
>   not exist is rejected, a FUNC_PROTO returning void is not.
> - ref_loop: a PTR to itself and a CONST -> PTR -> CONST loop are
>   rejected, a struct that points to itself is not.
> - dump_zero_align: btf_dump prints a struct with a member of a size 0
>   INT after a gap, instead of dividing by zero.
>
> The BTF is built from raw bytes, as libbpf's btf__add_*() API refuses
> these types. The test needs no BPF program and no kernel support.
>
> [ ... ]

Is this sentence accurate: "The BTF is built from raw bytes, as libbpf's
btf__add_*() API refuses these types"?

That seems true for only one of the three subtests.  For func_proto_ret_type
and ref_loop, the builders only check the referenced ID through
validate_type_id() in tools/lib/bpf/btf.c:

    static int validate_type_id(int id)
    {
        if (id < 0 || id > BTF_MAX_NR_TYPES)
            return -EINVAL;
        return 0;
    }

Forward references are explicitly allowed there, so btf__add_func_proto(btf,
100) succeeds.  So does btf__add_ptr(btf, 1) as the first type (a
self-pointer), and so does btf__add_const(btf, 2) followed by
btf__add_ptr(btf, 1).  Only the size 0 INT in dump_zero_align is refused, by
the byte_sz power-of-2 check in btf__add_int().

The real reason raw bytes are needed for those two subtests is that the
checks under test live in the btf__new() parse path (btf_sanity_check(),
btf_validate_type(), btf_check_ref_loops()), which BTF built in memory with
btf__add_*() never goes through.

Could the sentence say that raw bytes are used to exercise btf__new()
validation, with btf__add_int() refusing size 0?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48480397293
--===============6525563875043559998==--
