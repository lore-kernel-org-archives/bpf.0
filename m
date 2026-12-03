Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261408;
	b=ngnltFI5GQwQXnRKINjlspt1rOormMPxYfG0rBdc2yzyAs2odjTAfO6cn9pKMkd8PneS
	 ncvl90Qbfe4HmT7lm9aNxgZgkcCv/FVorWb5Ohv8iN5atkqKh5S+ZwZbb7KFELPdwdPzx
	 VIJ8fvnvuyZU03vK+9IpcSCHW4K0FXd+NC3N9OfLpTN06DC9X+tElRMK/t94VxDGXQvcf
	 oh4+/gFSDmBvOQu96QLrfl8zRLED1J20SepkRBtS5ULNR0m4TpvPo+fVkQmhv6/OXbeOL
	 uspouIk/8uOsHgqx3LkERiGEpt4oMsKA21PpUDn9eWECKIxQ3f79xZivYLvIYrKZ9bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ZYwzYR51ZxAyRsOHFgSUHEObl34knYbn8Nf09cKnZPg=;
	b=0fadaciNPD/EjcMysPic7E+zJ2Bkxki9q5TiSREVitun9Cgzhqqp6Y8psTwuHLHE5rUL
	 p4yrPK/aYWaTi7KNCQZj23k6LRF8R1hbHE4jfMbSUG+qHkEavfpSeJmv6/pX7D1z98KV2
	 DFZbw7TnC5SEYeprQH1o6YFc7vrszcx82R2NtAGoEDnKnG5K9BwoEBCvHGYuMGaL1Zstb
	 9RlmRHMDiPvWn+PAYHRKjZrRpNur80X7R4s69tSypvZdmUAvuo9uSBNKhpuMslkdYUtUL
	 TRxAhy93OnKO5SEZKrFaySVJHlsoq535fOoyuKIK2wx/6M41vBgCE2ajcX8AUEw2JjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxgYZTFU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E99606A32C
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxgYZTFU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BE691F000C1;
	Thu,  3 Dec 2026 01:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796261408;
	bh=ZYwzYR51ZxAyRsOHFgSUHEObl34knYbn8Nf09cKnZPg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MxgYZTFUO+Gf5wkNJh1npot55+RGRSrUBNILDXlvtdGFAAYWLRfZq2aTvJltUhlpJ
	 0dmYNrHd8508bAjBK58a0lVHFjcWdH0HXtYbERMsacVX7mFMuRp29w7WRTqtvQJnAJ
	 b6aw+lmvgxKAqxEWCawNIphW16nScoF06/uZ62pt3qE5+TrIS1NW9maNdL7Q54HwH9
	 qtC7mX4seYN9ngSaubsLkihnK00RDuHhjik760F7TkZQsfJ1wA0RRJ+3C3YfyNHfbi
	 KEdRbiqSanm8QWbHFfZ2ZEgqUybtidZOU9RZAnD1EfVDDmDfgZQKTpnt1V8BXbJtO9
	 ASYs1i0H7gKcg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 347703808236;
	Thu,  3 Dec 2026 01:30:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v2 bpf-next 0/7] bpf: Share subprogs between programs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179626140675.2283545.14743292262143551672.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 01:30:06 +0000
References: <20261202212743.647706-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261202212743.647706-1-alexei.starovoitov@gmail.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Wed,  2 Dec 2026 21:27:36 +0000 you wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> A scheduler or a datapath is many programs that call the same functions.
> Each program gets a copy of them, so they are verified and JITed N times.
> Load such programs together, with one copy.
> 
>   before                           after
> 
> [...]

Here is the summary with links:
  - [v2,bpf-next,1/7] bpf: Prepare for many main programs in one load
    https://git.kernel.org/bpf/bpf-next/c/8021b5d6fe0b
  - [v2,bpf-next,2/7] bpf: Check many main programs in one set of insns
    https://git.kernel.org/bpf/bpf-next/c/e14a1b797c3c
  - [v2,bpf-next,3/7] bpf: Generate landing pads for many main programs
    https://git.kernel.org/bpf/bpf-next/c/2d59b3a8d6df
  - [v2,bpf-next,4/7] bpf: Take entries at BPF_PROG_LOAD
    https://git.kernel.org/bpf/bpf-next/c/7851161035ca
  - [v2,bpf-next,5/7] libbpf, bpftool: Share subprogs between programs
    https://git.kernel.org/bpf/bpf-next/c/d47d7a8b0502
  - [v2,bpf-next,6/7] libbpf: Share subprogs in light skeletons
    https://git.kernel.org/bpf/bpf-next/c/91f8054f506c
  - [v2,bpf-next,7/7] selftests/bpf: Test programs that share subprogs
    https://git.kernel.org/bpf/bpf-next/c/11002df10384

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


