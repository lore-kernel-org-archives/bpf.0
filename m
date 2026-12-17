Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525638;
	b=zJj0rFNpHG7buGa64eczwk0M0P297TQcg6N0t9x/7b5mXOdPxrcVFQ7lj671eCWZ0eu1
	 aGC/8AAegarSntFGCRej3z0omQvBYtx8gEufTPb+CwYuP0Hv/Tqxfm1f0ovPJe697CKiz
	 pupTHDfkLpdz73x3tac4ZJ2jDZWJAe3k3JP37NByadBO1Q3nchxo6XpBPYcZnwf8TliBY
	 mVY9rDh2X2OhJbcdwkzftMtHUdeTYLBoPpi2hZVR8KsZ+1e+Stcyk5cIfs2FtpGwafr2N
	 E+r23XTjzT/blwPWF9zNrX4so4AzcHsz7VfqQeC91z+JfgujS8KPI2m0GkbHlmjBzRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525638;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=+hLIAJxdORqRVxaGzKjpBdvgwOhY+QLmy4laoNc0+8I=;
	b=zFi86zUEvXu+tzbpWAVBeTO+hTH6AFCtzVH22eBOqQD/P8YdARjQyWj0SydNjbTX8nPx
	 Kir2HB2Eu4ksi86HHjZVsM+OR4bqCkMnWMswljFAWreUlZLGdAZOgJ/W+CMOc12vhVrKu
	 POYVGP39UqWVxvpX2M8JwxTBAjZkSm94/tm++V2d8Gjl/NSZtmS6wmDHhr495x+jdOwcV
	 9LDoK++G9huQ4OOLGrw/E9nLvSC40pLJmSIuORalZVIdwLlE2khfOf32dm53YbwsnwEWA
	 OOWpt+dNj83wrLCaFXo5FVweJ244V+xT76wlBr5l3A7pAFgRrUiEDIxXF+8xMK/YzkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZRVpg8S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11500606A31D;
	Thu, 17 Dec 2026 16:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZRVpg8S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469411F000DA;
	Thu, 17 Dec 2026 16:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525637;
	bh=+hLIAJxdORqRVxaGzKjpBdvgwOhY+QLmy4laoNc0+8I=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=iZRVpg8S0dMkkwgnq7Xqn2P5epetXiO8ulDkdByxs62eokwAA7X6GTeGBMwQOK6jx
	 DqlzamJdywK4w2fllY6DQsDTGuzbHn0WMehp7HSB9kB7eH6cfSCbAdZHRXPc2hxguF
	 QHTQWbkM8pue/HkLlMCaGCUiG9pN2Zfqi/VitrKgbwuHOOaEViFzZ+caaTTGQrxcsK
	 R1lyf6a4jHNYQOQacFpPyUwS9u0DNXtmGvbacVrwFlDSPITRNiQzFXcUZ6TYWONYmS
	 TGt3GLK5PRo5L0+PPMxACUwQaH4+JDvlKf/WTx9I6zdnyol2KBvon8f9ssvqz11If1
	 yXmlPhy1lpHLQ==
Content-Type: multipart/mixed; boundary="===============1196371426757553109=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <113918c15352da0c1c81d9647fb791683bee5c5005f823e63a3976cf274ca38a@mail.kernel.org>
In-Reply-To: <20261217-perf_event_helpers_testing_improvements-v2-2-01a32e058bfa@bootlin.com>
References: <20261217-perf_event_helpers_testing_improvements-v2-2-01a32e058bfa@bootlin.com>
Subject: Re: [PATCH bpf-next v2 2/3] selftests/bpf: make sure that the tested perf program had the opportunity to run once
From: bot+bpf-ci@kernel.org
To: alexis.lothore@bootlin.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,shuah@kernel.org
Cc: ebpf@linuxfoundation.org,bastien.curutchet@bootlin.com,thomas.petazzoni@bootlin.com,bpf@vger.kernel.org,linux-kselftest@vger.kernel.org,alexis.lothore@bootlin.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 16:40:35 +0000 (UTC)

--===============1196371426757553109==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: make sure that the tested perf program had the opportunity to run once

TL;DR: Nit only: the read_prog_value_ret type change from long to int in the
perf_event_helpers selftest may be unneeded and isn't explained in the commit
message.

> diff --git a/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c b/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c
> index 2fc926327a87..aab244313b1f 100644
> --- a/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c
> +++ b/tools/testing/selftests/bpf/progs/test_perf_event_helpers.c
> @@ -48,7 +48,8 @@ int BPF_PROG(read_array_1_legacy)
>  	return bpf_perf_event_read(&array_3, 0);
>  }
>
> -long read_prog_value_ret = 1;
> +int run_cnt = 0;
> +int read_prog_value_ret = 1;
>  long read_prog_value_counter = 0;
>  long read_prog_value_enabled = 0;
>  long read_prog_value_running = 0;

This isn't a bug, but is the change of read_prog_value_ret from long to int
needed for this fix?

The variable is still only assigned from bpf_perf_prog_read_value(), which
returns long, and the commit message doesn't mention the type change.

If it isn't needed, could it be dropped, or explained in the changelog?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50097928750
--===============1196371426757553109==--
