Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170976;
	b=DapbCnfT7J9hmg7GzO4FbeT8E0WJY8+NkW4ZDVYAb1KEGDG5EsT8375POO6lvctB2ihB
	 8k1UEPs5nTW3AFA9NeXPJfK7nhdA+ZqhlqRvCMVNXxxB3w8DgCRf9H4PgdZtf/UsExNDQ
	 TOiqtI/2SQEXturZooIOEdLJbgrcCw1/moa/C9DLOoAsvFomnjXg5ehVYJZdqQTDxRSjr
	 akOjpeKSF3ukJafCV4/Z996bbAj8xJZTw3njgNqtqMGeKvNorpGDVZZ4rQaPugHqe+lUL
	 8vm0kd5XpKjgSVpzy3ltZC8BEnIsQbF8DudALkoxeJErjsgVx18Np9gsGk9TVMgGRUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pQQL1m+ue5wE7ocGS2l8+mGH1cwmTSWGJUGL8MZfvmE=;
	b=aBtZoAzVGufb4XTvWUakQ8Il8FeDttebevy2/qoPU65UwiCWjBIWjLHw3fMHiWhj6hpc
	 EVc/b+FNxFFtR6BTq+bpbXK8qA2wdCIGn47rt7C6KAZbN2G68oHjVYkcpsBwcEZt+txWu
	 80d3bGdYPZKoiR8A4uIeibFbiRzGsXtU6eHCstbYw+up7rGjVm9/FlTfLu1RG3f/VDl22
	 v/D23V3cNJzgbDFU+Dn0LdFPbiKI5EQ8D9vwNr/WP7RgOQYECzn0RptVb+ij+Wo8IxpSO
	 7p8Smrtd6ocoxP5Ea039Jl59K7ye/wdyN5EHG5KSLksYEDg4I0eOjdfJrkgBQdgtpDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1V9XrwF;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2531606A31A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 00:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2531606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1V9XrwF
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so116095135e9.2
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 16:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170974; x=1796775774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQQL1m+ue5wE7ocGS2l8+mGH1cwmTSWGJUGL8MZfvmE=;
        b=a1V9XrwFkNaYwLPRJC/robscbu0RAkmavdLUT6QIwj9s53MP0yUt2L0A1vLfO8JWgb
         M1DPWWAA27LLd1CzgKi2kT3MM4V/5/3jgU3XYTpx2w8UCwfsDCgnnqLeXqFeY7VlCUks
         I5hpl4M4CmwWa7r2xaqEoLR61BkiomBBa5WF+02c5wKNpvNv+yAVZX3etX8GNcZoKbf4
         R4ukRbNEj7HW3BDhkiB5/2/5dmZywKLBDg2EF/6uLs3B1BZ/6YEOwWBeTVhCXJsKVBT/
         doJU8Bv7ndKi4RP3IPxXr0JIip3yAOU/HSOvtmndmEDMK6CGA2rSBz8ldhZ/nGfInBi0
         3oxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170974; x=1796775774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQQL1m+ue5wE7ocGS2l8+mGH1cwmTSWGJUGL8MZfvmE=;
        b=fo0gdz5OmWSxfnJsF4t5W489F+e2Q9vRmVcaosEO9wg0rVXu5vhQIxGnXpc13VuhDC
         QS6BjOlDmABlqlTOPVQ2QysguYibvVjHpMYDchd+b2Z7+qqij1kTjGVO+6KivqesiHhK
         ocSWj+lFaeRwb5pdn2GwTDcyObz81pyIi33glRjad+SvHq2roe36Gv6hCiZrCunKF1WZ
         y1nGq+jBmdWltd7WQ8h46yY5i4K84Y2IHvnGqvtgw55hA/LrPP8JRB7ebqE9cYTpQUw4
         tgZt9KpWPv0GBMIbLR16k9uFRPx4uvoyxSNnU8UVvoLGKpXCAmUJDdLkOhmgsOKBrXz7
         Wphw==
X-Gm-Message-State: APuU4Z/5QyHkwbNeIG/BnZtitbtxoPpqV5KrTqh0tRwhwN98xk2cPmjL
	x9dxXl6ScKjwRaECkPvwPlq6DjwXtwZA+H9eaR5lJ7EImlqcV7km8b/858c2Sw==
X-Gm-Gg: AZFdTZfePv7YP5LED/BZvNEqAw2fex5SD3y+vVM8IlE43UK5FHmFf7G1/TvR+XklVlW
	zdJYm1DuP3hApLep6leOXiWZdkbhUOi1b/JSkb3jh73XpSLm4Rmvt8ScLq24+AoTKJH/82Lz4nn
	HuXhXDSPizaQMzl5/svwDP2tOsqiFtqIFmol8q3D/naLROS/YVDBohpFHJiAWlYMY1UBHY3F8LX
	Qe7yy/S+hHekCW+D5jH4ORn3lSgGhY4UpuaW31PyYn00nt91MfpL9Jysw3VeEj+cyqd/tTFYGfO
	cMrAetiEGXqyWxs9/eNCW6qeaaQyhKOGxUeG8YVjfk9uwTBo/pJiV8xAY98lYR7aakrXZrYThuz
	y/Z/OocXAhwTlSb1+Vv/lC4pJSL6sCve4PTgtaNq5HfretCjC8XoXtr1g9vunYv1EpZpWIk2eWB
	xPzDTGnZtRWYAgC2WVGZQmlJZAK+mFVut5D3WKG6cPacGYN0lQ1Cjbr2tGANAbUyvQwOivegqzh
	c29QuxBot7OSq67Dc9bo9H5KJyimLHqVbZSZc8O1Dq+wiUnJQUXSj67chusGjyhq/GroCdGhfV5
	FK5g7nK+FBobpb81fVCPHU3IfjQZK5Sai1uZXTpko0nd30DQtQ8iFPYpeBgn3Vs05D5LApi9Hox
	D
X-Received: by 2002:a05:600c:a08e:b0:4a1:fae5:f2e2 with SMTP id 5b1f17b1804b1-4bb887e0682mr790584405e9.4.1796170973847;
        Tue, 01 Dec 2026 16:22:53 -0800 (PST)
Received: from andreayoga.wind3.hub ([31.189.39.21])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f281sm70636835f8f.22.2026.12.01.16.22.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:22:53 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: sashiko-bot@kernel.org
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH] srcu: Make srcu_barrier() wait for nested deferred callbacks
Date: Wed,  2 Dec 2026 01:22:45 +0100
Message-ID: <20261202002246.193052-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-243937@kernel.org>
References: <20261201175532.72556-1-parri.andrea@gmail.com> <sashiko-outbox-243937@kernel.org>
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

On Tue, Dec 01, 2026 at 06:08:51PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> This problem wasn't introduced by this patch, but can a duplicate deferred
> call_srcu() truncate sdp->defer_cbs before __srcu_defer_drain() runs
> [1]?

This is addressed by "srcu: Detect duplicate callback enqueue at
registration", which is queued for v7.5 in the RCU tree and is in
linux-next:

  https://lore.kernel.org/all/20261113005017.2772440-9-jfern@kernel.org/

It moves the debug_rcu_head_queue() check to the start of __call_srcu(),
so that a duplicate is rejected before it reaches ->defer_cbs.

  Andrea
