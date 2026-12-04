Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409422;
	b=dug0ZRj4gXwu9RtgGctvSRNEuVsuqDeuQl4NtT9wuhdu216XyHZNlVFSMCpo+v3GjPdt
	 gpvZkOkSDzh/qS+bwWCH4XyHb1dl9H8od05n0Ja1g0bVdI1ZTa8fu4E3d302SrICt4fQA
	 B/qBVOX0xoQlbY7jUpukHidf0LTUC7iWpUSr2w/C3CMAq9g3aSODXf+MR3/AIsaYSmbwl
	 2TPTJYG/pfasYPRqqAmJAyHK/7CeMfxe/wyW64ffnYt2WEd75E6z0vRv7YRsjK5bPzRrK
	 vrIOmPvu9NA8wkwtOz9LfGVKSLGI3oJzffD5lNjbbxgbVQqrmoMVTMbFI9JlZtJqQHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gkuBLkiNXsSUcC03iDOb3Pzn7198Iq/MHlahmEYdcVU=;
	b=Wk1TLOi10eydYTcV7jEJg07zOpEcA9YhTJSQ+8zOQ5KZYsR+/xpXUMnn5nSHlcUmYBIs
	 RJvL1EpfHlq4CaQhVYvbi8r4P275JU3w04QUgaD/fCZd3DUW0ymOUibgD+23bWkOIh4gX
	 9EVagZFl3b079XVSSzLzgCTL2g5yctWQAt247amDnxiA4IvhdD/MFUzNrQZaLYtIfaSIl
	 lcaSOXo9cNGv4Z8l4E9HwyFbPQZm8RUp8iPoaABJ9fuqhsyh/bEAszRKx/PWKHtvCnP55
	 du+1yXLrrPMGNFmvrZ5Q5VHlxKvqlR82/Kxfi5iynmY4oetR3EW4c9JccZp0Fxb3r/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SALwI0s6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1B6606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 18:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A1B6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SALwI0s6
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b335eeb340so10064687b3.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:37:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409421; cv=none;
        d=google.com; s=arc-20260327;
        b=ICPNUN4tLNhS2ic2HghYUWKBPl95D1UzT5Sxg7gd0UYwnpohLDAXh0AQ83q7qcEMZ1
         eQs4moez8V68kkEwOFpcsMPdTN3BCVJPpVGHHA5cc3IJPD+4UvE4Qbalbsbb0QkncYf9
         NtXyXHnUN4FFXvu5QnK7fFtbNYyU1hG6VcwWdiZtLdEErFB81R7oclTJ+NNWbro9aYYd
         +tcth2DIoLlYPWjlb7xDrHPMviwjtwLwpgRCePbz9igyhdmS13me3OR2CuIzN5uVVFhB
         jboFHZQQsUenAhCK9AY6f+MVm5ZMdswr1ann36aW8XVG7IUvdLOfd+zjT0HzkwLDT+8S
         Eauw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gkuBLkiNXsSUcC03iDOb3Pzn7198Iq/MHlahmEYdcVU=;
        fh=PJErOa3fYdmaUKQ2iri78djxDi/HkBh6QqAVvZO+c7Q=;
        b=nBFoirwzrIcfxrzT66NtMhWHxYqhrv/+cL0AxyB6Pgq3rh4QRRU1SMbj9nYqCAr54G
         0QSDmQIgF0eDGvVXZmqiwmNcPJbz9nOqjwBitvfbxxCOJYWLNZvy1UFMgroxvHqIpjaz
         EXZ519ey7vG04Jp9AlVhYwyL6JJNHwy2g41q75FqphoLBIQdMdEP3pCWADwI3OJHYp+g
         Nv5IHqLa0jTABlS7ZCuU1BUKNZgnIUmfBHLIhdPhCkqV7KETmYAU4djzwEv+4bPi4GD2
         gYhkMImE15c0+PwL9ZoRXFxULlI9SaKphDsixATi5icvToW7t9Z+MKdWjstnogOW4dMc
         j+pQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409421; x=1797014221; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gkuBLkiNXsSUcC03iDOb3Pzn7198Iq/MHlahmEYdcVU=;
        b=SALwI0s6/t85jFovb54cdMuVJBIQiSXhlB0XA6Yzwzl54M9KSClk2EEp+jrMhTjJkh
         6fbGGgLeQrfh7uZF2sMrIq8clPQTeb7jYN7L4DFEC8fFVVHsYXzMRLMlU+fzE36Hhe0x
         eJiiq1S48IpZ7RgOG2sDfuSIieOOyi2uRsKt35iB59YKzHxnu8+kQ4Cvs1nWv0KKmNxc
         o4u0+VVLOo1zYJSHZNzeEU4d7PcrKO2lv/Vj6ZqidrMzKjsSdmxv6r02eF1XdHYSJEcr
         eRV4ZEoiCX70HP7xUGY+s9LO+kUgOTyAf5UnplsjI9JQed4BBYG7gCYvL/NZikBpjzGK
         hGiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409421; x=1797014221;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gkuBLkiNXsSUcC03iDOb3Pzn7198Iq/MHlahmEYdcVU=;
        b=ZEfN87mbfK6EpW3l5VhyKdszg2RoDAK7B1nqZ7lyB8gUZ+9u6N7Jk4Cw9lP4sham2E
         Bw25CpWjjDtfcybAI8+F2227xBbEWRqWA6WxDeF3DmPFciQxmPJsZvfaT9PNMjuhUru2
         /X0SAZNRRcMcl1ZiGN+9rOHecR3iACNjKOxkS8i3F/rexEQ1wloYXfz3t2Kl2U9y4WAD
         vFYitJMWXiE/Tv/nyPdvwSnvAND2x1JLOB6KlXUTyaxwibC2IfX2fWr++AveDN82cfNs
         i9hSR9VuxY2dOn8z5I7qEUz2aE7qPzPBHpDlCMsWPTWrKBEV61WRAq3laJecgsVC9V4V
         Rx3g==
X-Gm-Message-State: AB4q+uFINO6RB3hieqMavCfT1XGMTQdkaOxLukHg+E0WpOq5/l4UbWQy
	/c94fpLFUq2wl5Om6tMISbiIxp6cwVzjCbULeyYgXPoQbt5Hu18jdoTPzeUqg3k25wJUfXsbPBb
	i1tCrD4ehXo3ehlCzHUi7KqRPH+cTGLo=
X-Gm-Gg: AZFdTZdIvTMQM4WxK5Ek/udJjxNBJlqiCpMAqhwOXvPVW4qPfLup2kFMb6W0f9Cu4uL
	Y2yRwT+3IGGfnYZibwp7kUPzeCk5gwvCVODJ1NVvMoojUb0STLytOVLuBdL9PiWp5RwYI3dxfFn
	E7sG4ymMlrKRDIHUwZ0e2qA6YcYTMz8NQ+Odfud4WTCo4RIni4jlPM5atmXJNbjWGavTEsNjEc6
	E2sdDo1CfWeuWYAVuEHDoucH2KHHwAzJs8t9pCXgUZ1CfSZC7tJiTJZNypZohz65E8qK1ZrIlXS
	zAoTxD/05jH1O2TABnkw2P6V8pdDDSpL2wkb6n5Sfd1OL9hbV4HjKhH74qwVPddhF3hwuSrl2+O
	IENXmSxaNz8sM8EoHWma795abGaWkND1falbn4Ug4z5qY/gWXDu9c0D8KK9oo3y5Y70QIOM7zsi
	taTi2V
X-Received: by 2002:a05:690c:9c04:b0:8b3:4b5d:b27e with SMTP id
 00721157ae682-8b660dbf570mr14785457b3.97.1796409420951; Fri, 04 Dec 2026
 10:37:00 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204170206.73462-1-arya48.yavari79@gmail.com> <8e708e96-35f9-4dd7-a97f-522cfa85df76@kernel.org>
In-Reply-To: <8e708e96-35f9-4dd7-a97f-522cfa85df76@kernel.org>
From: AmirArsalan Yavari Darani <arya48.yavari79@gmail.com>
Date: Fri, 4 Dec 2026 22:06:42 +0330
X-Gm-Features: Aa3M54qmk-c318RM958-15-lT817WQf9A21T5NwEQWpU3j34ahecw1D8CHKLb1A
Message-ID: <CA+vJ-vsk2mftQPyMbs5-0i5eqE5-m9DojDvh9WHMoFpatr_Xog@mail.gmail.com>
Subject: Re: [PATCH bpf] bpftool: Fix address comparison in kernel_syms_cmp()
To: Quentin Monnet <qmo@kernel.org>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 21:25, Quentin Monnet <qmo@kernel.org> wrote:
> Looks correct, thank you.
>
> Acked-by: Quentin Monnet <qmo@kernel.org>
>
> Did you actually hit the issue? On what arch, if you don't mind me asking?

No, I didn't hit it on a live system. I was looking through
xlated_dumper.c to see how bpftool resolves kallsyms addresses for
'prog dump xlated', noticed the subtraction in kernel_syms_cmp(), and
verified the issue with a small standalone reproducer.

Thanks,
Arsalan
