Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974285;
	b=y5R0awf34Jm3YaO0VBAvLyrANkRp90/D5nmj2aKwTPs2WGtgDrTltPJwfgxRqdNXQsIG
	 7nVKA8asQ/YUwtdUGEuEuf3EFySGWVJvkRaa2v+yDo/qssnoplSQpfVWiql4tmKU4Zxem
	 ryqHSH4/3CF6xBJcrLS97tfRCG1T4qt/xOC9lRizQ2WEf1OMgngiWzwXzaiNHvZANmcKM
	 9xxAZ8N+nHvECejCmHe5HWAHVYq9cUo3z1mlZmKJkQyqURYkHOtAGhP105gheVZ2UaNyN
	 i3tDKAH1OlZb1amVuI8sUUKJF7qpuSuwcW3EDJmV1dmkPCcRcoXYVfuqHU/fbJCYEgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974285;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S+h6qqLCdnMGDkqyjZ+uyZz5UKifMeVMn+xG1+W7PYw=;
	b=tKxJEGLJEvJSNlUJSoIvIKaPhOoGAOsIHNdTqEB94iVduvrVHdb8ugir1f9A0n7LX/5Z
	 UMTF22pvRQWyuPd7DHsGa7CkZq14UJuhYIdWHuhcWixshx+kGK+uerCx44CfkOYhTipfa
	 4rQyYkU0aHJpZIVI6BgFOdXOOMKhZuplVTo/bD+7qpuhtaKQ92FHKvHdPiqF+oTjn2b3s
	 e0a3K0JGU+I+cOt40SNGzUXuBxnJwremFLIAiGzDelxo+YPqdXtXyoOeGUYeAB6RScHp7
	 iu0utGh2Cz7P2VTjVptYZXL+SXUJxnhVw9GFAZLBN4Ea3o9mhH9L7xTPukw2MwkresA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hscDPXYc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8747B606A31A
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hscDPXYc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5116E1F000D9;
	Tue, 22 Dec 2026 21:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974285;
	bh=S+h6qqLCdnMGDkqyjZ+uyZz5UKifMeVMn+xG1+W7PYw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hscDPXYcNvnHuht2wPLcDQaU1FX2oHMbT0M+PJZVOO9h+lpKbMY88IEAXsoGTv1Nd
	 Vwlm1SibIXqD2uCEaFx+IPuCi2oN4VcB/4vBpLGzKM9cqrAYv1NjKdAVqBCNN+pivt
	 0gZRewT0EqoNLPzY6kzvYvfTXk97geiNxQLT3vxHKFqYzNvZoQuZslv22/9/jJGg6w
	 7Oo1njzNCrKl2I7acFcrcq692m5ISbMpj57fd4+Kag5zgInB8jWk1HPcnPcjWcloDD
	 PLuA3FyIjuJuprgBEpnk6lqpN5Fe9tyTx7UM+zlWAhaItkHB5uuPKSi7DT0HkJe5/+
	 dCVtedpZQJFHQ==
Message-ID: <sashiko-outbox-285030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 1/2] bpf: Normalize probe loads and atomics
 in xlated dumps
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vinicius Sampaio" <vldsampaio@pm.me>, bpf@vger.kernel.org
In-Reply-To: <20261222210905.43708-2-vldsampaio@pm.me>
References: <20261222210905.43708-1-vldsampaio@pm.me>
 <20261222210905.43708-2-vldsampaio@pm.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 21:18:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: removing BPF_PROBE_ATOMIC in print_bpf_insn() regresses
  bpftool
--

commit 49d1c328b295bc07cc81f7c178b5f2de5f1800aa
Author: Vinicius Sampaio <vldsampaio@pm.me>

bpf: Normalize probe loads and atomics in xlated dumps

This commit updates bpf_insn_prepare_dump() to convert BPF_PROBE_MEMSX,
BPF_PROBE_MEM32SX, and BPF_PROBE_ATOMIC back to BPF_MEMSX and BPF_ATOMIC
in xlated dumps, and removes BPF_PROBE_ATOMIC handling from
print_bpf_insn().

> diff --git a/kernel/bpf/disasm.c b/kernel/bpf/disasm.c
> index ffde0a46841d5..9b460c097db06 100644
> --- a/kernel/bpf/disasm.c
> +++ b/kernel/bpf/disasm.c

[ ... ]

> @@ -261,9 +260,7 @@ void print_bpf_insn(const struct bpf_insn_cbs *cbs,
>  				insn->imm);
>  		}
>  	} else if (class =3D=3D BPF_STX) {
> -		const char *probe_pfx =3D BPF_MODE(insn->code) =3D=3D BPF_PROBE_ATOMIC=
 ? "probe " : "";
> -		bool atomic =3D BPF_MODE(insn->code) =3D=3D BPF_ATOMIC ||
> -			      BPF_MODE(insn->code) =3D=3D BPF_PROBE_ATOMIC;
> +		bool atomic =3D BPF_MODE(insn->code) =3D=3D BPF_ATOMIC;

[Severity: Low]
Does removing BPF_PROBE_ATOMIC from print_bpf_insn() regress bpftool when
inspecting older kernels?

bpftool compiles kernel/bpf/disasm.c directly and passes xlated
instructions from BPF_OBJ_GET_INFO_BY_FD straight to print_bpf_insn().
Older kernels without this bpf_insn_prepare_dump() change still return
unnormalized BPF_STX | BPF_PROBE_ATOMIC opcodes for arena atomics.

With BPF_PROBE_ATOMIC removed, those instructions fall through to
BUG_%02x instead of printing as atomics as added by commit 1f3cd9719c40
("bpf: update disasm.c to print BPF_PROBE_ATOMIC as atomics").

Keeping BPF_PROBE_ATOMIC recognized in print_bpf_insn() would preserve
compatibility with older kernels without affecting normalized dumps from
patched kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222210905.4370=
8-1-vldsampaio@pm.me?part=3D1
