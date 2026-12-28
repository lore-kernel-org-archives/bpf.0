Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798494307;
	b=dfMnkedAsNfz2+F7B/QnQmgo9J1eoDR9VoXgn53O4Gjl5SFlW0UwX1cLnaFc66QR3f7v
	 Ko14/Bn7OlKX3RYJlsiSB/UxfTtQW60q1/7u3jGIYE1qCnvto5/KLjSh3LDPDYz6MJsU+
	 3WtCHo7KkYpnuwbvLUKiuuTwsQEdkVvxhmqeksTtbVc/O4XkVk0QAkuPHLi8vfKWy+FU6
	 SwwMAi/HoNsVWBBD4cqqni/Vei+MVqeSeX5jCjV3nV9PEVJ9afttDeinoo2Q7O0qRqsad
	 yCi2pYPiYW4KPjrZnctTnR6e8qveTsfcQb3dtJNmXGh6Dz1aa/9lWr6trTrvT8y1/7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798494307;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=INspAhMSurYZreAhvPRQuvexTsFOn2ExeCSD21DSu6A=;
	b=SwCHaipRn+Gg9gkhXYsrN/P58+Q2wzlbsiqsm8fj2bkF1jOh2rbiuhb9iSCp7eSl/bZT
	 nA8qsOfC9RvmeFmpWMm4Fg8q8wIsHt6/y5CVeymSWMgKrT+jX94BVeKP1M9uxFmGCvzuj
	 mYktfl1cWpleB1ytInLeveKiBtGkdOLSBCxo3u9x+7fmohMS043gTbmTnCVdEJYCNDHa1
	 dMquDcIQrYpjRsIntB01bk/d5XwbSITrMDJMqrRy1r4UZj2+6UWTlWkJqGQDXhxIx9KL1
	 qQ/6xamv2/ZjXmlKK7a7AUzmccONBBYsSZ4OYxO/HdUrg4l7ojHwwwKoLPTHG+NVtvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=condado.dev;
	spf=pass smtp.mailfrom=condado.dev;
	dkim=pass header.d=condado.dev header.i=@condado.dev header.a=rsa-sha256 header.s=protonmail header.b=kUtNcg2L;
	arc=none smtp.remote-ip=79.135.106.25
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63576606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 21:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63576606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=condado.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=condado.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=condado.dev header.i=@condado.dev header.a=rsa-sha256 header.s=protonmail header.b=kUtNcg2L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=condado.dev;
	s=protonmail; t=1798494303; x=1798753503;
	bh=INspAhMSurYZreAhvPRQuvexTsFOn2ExeCSD21DSu6A=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=kUtNcg2L16nB8xqmo/RYfUhAujwwLMIav4ybUUyliILyUuFMXfq+P40TXFFPcmKmL
	 jlMT54mE1uOER1wwLGrYvB0jypCofkajfZHrk9KOfilKOep3HpfYHlJbbxskhNp9uk
	 luXqyts2gREAKQfG5WbXo4tyOpsVffacz3Ts7ByimJdKvr3OgOFay4TAbTOgEdgOAQ
	 K6EOUDaMSXOVwDeTCZ6ZNJkztrAMu1A3YWS+A6aRPm34nUwyvLotmeL3+TwTTqp8OX
	 EtmpsMAfTCswom+WxjlvCg2Zp/Uyhk/Q4rjEpsewpMxOxsfl+3zW6v+zNJStWdbLnm
	 aEjNhung6S+tA==
Date: Mon, 28 Dec 2026 21:44:57 +0000
To: andrey.grodzovsky@crowdstrike.com
From: =?utf-8?Q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
Cc: bpf@vger.kernel.org, andrii@kernel.org, ast@kernel.org, slava.imameev@crowdstrike.com, martin.kelly@crowdstrike.com, linux-open-source@crowdstrike.com, jp.kobryn@crowdstrike.com
Subject: Re: [PATCH bpf-next 0/5] libbpf: BPF maps manual creation
Message-ID: <xsn35XguLR6HN7Rgg79qQJAX54J5Rp7mWHICnTGLoLRxzcMNAnfNnHbUKzbNGD5MGd3s0KMFJ7tzH6W6qy5mfg-pSJyGFDS5oMBX8H5nMGc=@condado.dev>
Feedback-ID: 148305326:user:proton
X-Pm-Message-ID: 1cd628fe1e6a0eb5bb3945c6577cd7aca0da4315
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 04:26 PM Andrey Grodzovsky wrote:> A large modular =
BPF object, whose set of programs is decided at run
> time, therefore spends kernel memory on maps it never uses.

In the earlier thread [1] you asked whether memory savings of this kind
matter to other libbpf users. They do for us. Tracee has the same
shape: one BPF object with 235 programs, and features are switched off
at startup with bpf_program__set_autoload(prog, false). The maps of
those features are still created today, so we would use the create
strategy from this series. I haven't run the series against our object
yet, so I have no number for the maps.

There is a related cost on the user space side. libbpf keeps its copy
of .BTF.ext until bpf_object__close(), and an agent like ours keeps the
object open for as long as it runs. For our object, right after
bpf_object__open_file():

=C2=A0 heap held by libbpf:=C2=A0 =C2=A0 =C2=A09.5 MB
=C2=A0 of which .BTF.ext copy:=C2=A0=C2=A03.9 MB (82% of it is line info)

As far as I can tell from bpf-next, nothing reads the data in
obj->btf_ext once the object is prepared. The func_info and line_info
of each program are copies. bpf_program_fixup_func_info() only checks
that the pointer is set, and that matters for MANUAL programs that load
later.

Andrii, would you take a small patch that frees obj->btf_ext in
bpf_object_post_load_cleanup(), under the same has_manual_progs rule as
fd_array and the module BTFs? It adds no API. If you'd rather keep it
as is, I'll leave it.

[1] https://lore.kernel.org/bpf/CAOu3gNgXcryEHSjSxW7u5Nx-RBj9Bfn+h_YZv5fGvD=
+0arGvBQ@mail.gmail.com/

Thanks,
Geyslan
