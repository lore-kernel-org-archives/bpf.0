Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504531;
	b=00PZxJocwswDFhNYuttTPkPkvlitlB2+AdOeHOTjRoI8qMfi1QBZXvRK60YJfgXnYxoG
	 shNoK3C8Qydp8YNaOmQ7asY4Yocx3jt4LQQkt36nXMkI0yYug8dpAi616LqITQwxyIZyj
	 S7y7egVfBuUT1ukpCrtGpuG1Cu6eitkOxHtVPpOrVTfrpSlt9PqjHKJf43oIGo3tfhnTh
	 FgW1sxCtY5AusPaJKC/z4KPJD+FbpaecTZLZ/9zNN/Ma49UlBvLU84k5HcX4XZRKfJ2FO
	 qtvUNgsxS29Q8R4eXOZYQFtMnyYspy5R1Kz4angb3n/3a+zNQDt2snr0P/+ZTl6PtLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=piNPSI5ci1961QuozM0hCXBqXdfG6NTQapV+0fSYR4U=;
	b=e9wtxyQMYRPdz3iH92K3fEHExUwCk1f2wzuVghzT7Lx0cCbSymw7SeWe7aG5g27g3C6d
	 aetKUFeQmaVqOYav4/WIyACptAh0LL38hOMgXzgUX0KAJ7xlrum3bCr6UdIv6/poMouvl
	 E82RoQkF41ZEilyQXoXgT8jDrVB7M/c+vaUc09sJTIZU8aU4I29n7ct2yqXlbKJeNJURz
	 wyzqvbWxXOBPIMkrZnR3Q6C/FDxFWvn8feLYVH2dzCNFwzKdYwpzvU/HEIMk25wjBmjWt
	 lfOoJViIwyBcEM/gWkquXOVV7lSWMOCq9MBhmz/ahFugtxy4Uy3aVnKz8WAKsATNP1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YW8EATGO;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6B9606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 00:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE6B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YW8EATGO
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c56c646b924so802202466b.3
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 16:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798504529; x=1799109329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=piNPSI5ci1961QuozM0hCXBqXdfG6NTQapV+0fSYR4U=;
        b=YW8EATGOIAQGN0QqLukL6rK8AYInh13D4wLZI9ttK5+nbiPpRKkXeKvB1IlDBjIOlx
         jsOz+r1vq1hYfl2yHBP5XTfz1/OXIOb2md1ZnaeYx3pBROJJtQU8RYsz6X/SnuDUfxkV
         ca8SoCZyTHyKbNRHp23XVm27WvUTq3zuzJCUlvP7qJKyBoa/ZM/rq3kz0JxnvQ/9uBB/
         Fv6HDwVU3uopWhKQf2nnsLyDoOn/GdQ4xTXboB7Mi51BjNSxQD8Sq7EkNb1vVN7MOwvT
         zZBWyEE6w212yN0jmr/ID6t+64lKWdkTJFeCYBJBG7VxTOTDNyamGx1UUmBIk0C9drid
         pCOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798504529; x=1799109329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=piNPSI5ci1961QuozM0hCXBqXdfG6NTQapV+0fSYR4U=;
        b=StHoQlGkF+J+RDRiUu3uxLVPj3qP++WrR7cfpJrDLoRmiXetSbTn3Ys7x9nMICb3bh
         mZbqO9XEw/vJk1CPQg7XgbK1rbjbBSwCai2UQ81uiyyUFM0Xs2yMc6YaBZVdlZuF2PDv
         wLBzPfhgqv63BaOerJEHFruX7cnkUB1p6nBzvD6eiakuCstsify1bJqTh35izcNTXJbi
         WkHkncHSYtQq52kPWunJpuwVI+MBDpsFHJuUR2akSTDxsjEl5zGvv7XG3AT7sJTk0Agg
         Th7gocQUQGW457QroMLGZrprWaT8s+4LtnqkjmQrBA/5vnULnlyz0EXBif98TDJTDDB2
         bZOg==
X-Gm-Message-State: AB4q+uG5pciesLAqAsr1nhENZpAYavoeglnGvLi5a4WYnY1tI107WwE9
	fRe07gh4kKuxW/jhGF7XLNb9pdEz9DCL5zRoRzYrtW/OG+vCPIaLWuxrVN2OR85Femc=
X-Gm-Gg: AZFdTZe/fhL2fkNagRBGA2EfbT5ilCkT9hKZKeSzXdoXRAryT48Jfn0g+z+vb8AyqLg
	g2OxHc7bhAb6Hx5MVECH2G851jKN26QrgKIGAFoaCCcbveCJ6lCy+S9HWMVyUVKtkDdv0vh0hc4
	FUUtyDA+rJVZ+SlSLMN9y8wYthRyz9eCQ4IsIi2Jvu6zqTSJ8Kj63RNTTR5YpV5Yoc04jKIxtD2
	sxKG1ZR44E6DyH+EN/kr1hwDqUP7YbBphNIiMxGWjjKUYRdv9fGiZAq7HzuXTw5+OMz3FbEwKn4
	BpHsv0VCMLN8R1hx21bgPOxEl6RninUA3L8+hU+RZyMs6MmoC+nA2NGSVDtfPwyOQVCU9d0VFxO
	AktBVMf/zn40DgFBekSL7dZQDPb6rm17e3dtwUiqfDAiL/smcTUhG2OnHalDIydkiJVcIJdTabc
	ZGvvV1iML1ASW3g3USUSBxzDaJ0Fs4KCjjrrhELR/W+InDfTLdi9OUEAgdSmm7uy7OBYrG7y+dZ
	okbqLaFqG1nuqW89Y29kO7/ckGbS7cxAfpAZh7mzEunquGvuNQ2kvWohZ/JMw1I0WmZzNd3Rn4q
	iqaJc1nDCiu/DdxBRjsNteVKQhnNwLyLJ9uGSu+oRCkqaHrdmdZCTaUghBMVvFKeA9OVtvtkPea
	mBCTvihzdsMRb3dpFwuoK4DD17vXjgydBNYX93WkTR7Nbjh7+fFAo6tXd+W8p89Kn0gRpOFdugw
	t8aTP0maJyQHVJU+82Rvenlmo6JlH3bAFyv82NXfO+
X-Received: by 2002:a17:907:da4:b0:c59:bdf2:c5d3 with SMTP id a640c23a62f3a-c59ea94435fmr1225523266b.43.1798504529201;
        Mon, 28 Dec 2026 16:35:29 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a3f58b49bsm264150966b.15.2026.12.28.16.35.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:35:27 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: Josef Schlehofer <pepe.schlehofer@gmail.com>
Subject: Re: [PATCH bpf v2 0/2] bpf, powerpc: Fix two PPC32 JIT miscompilations
Date: Tue, 29 Dec 2026 03:35:23 +0300
Message-Id: <20261229003523.743446-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228235619.48925-1-pepe.schlehofer@gmail.com>
References: <20261228231150.734223-1-utkuerol71@gmail.com> <20261228235619.48925-1-pepe.schlehofer@gmail.com>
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

[ Resending to the bpf list as plain text; the first copy had an HTML part
  and was rejected there. ]

On Tue, Dec 29, 2026, Josef Schlehofer wrote:
> I tested both patches on powerpc32 hardware, a Turris 1.1 router with a
> P2020 CPU (e500v2) and Linux 6.18.68.
[...]
> There is also a series by Lukas Stockner that keeps the merging and fixes
> it: https://lore.kernel.org/linuxppc-dev/20261201165313.413960-1-lukas@lukasstockner.de/

Thanks, Josef - much appreciated, especially the testing on real
hardware and the unetd/tcp_in_udp_tc data points.

I should have found Lukas Stockner's series earlier; apologies for the
overlap. For those following, Lukas's series

  https://lore.kernel.org/linuxppc-dev/20261201165313.413960-1-lukas@lukasstockner.de/

fixes the same MOV-folding miscompilation by keeping the optimization
and adding the missing conditions (MOVSX off==0, ALU src == MOV dst,
src2_reg for all ALU ops, and a jump-target check), and also fixes three
unrelated subprogram calling-convention bugs that my series does not
touch.

My patch 1 removes the folding instead. I think removal is worth
considering on its own merits: the bpf-ci review already found two
further holes in the keep-and-fix version (patch 7) - classic BPF has no
verifier env, so the jump-target check is skipped (reachable from
seccomp/socket filters), and the verifier's zext rewrite moves the
jump_target aux so a rewritten target is missed. Removing the fold
avoids that whole class and is trivial to backport; the cost is one
register move where the fold was valid. I'll defer to the maintainers on
which approach they prefer.

My patch 2 (masking the 32-bit shift count) is independent and isn't
covered by Lukas's series, so it should stand regardless.

Thanks,
Utku
