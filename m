Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870915;
	b=LEuJf5LG3RyFT0rKs3d+CFr+xYbKOOnsXJO+GFP+KsIAVgcq5t+6AdjRrhrlVNFE8F+B
	 KgdSrYRd1IdY9kVqk4SzjoD7kif4mlNs/awSGwEuGoweENOgWIkc0Degj/hQw7M6ckHxx
	 39ppJb00ZALM5efcICFojKNxx/re0cn2gyxEwn85iGkMDMqee2gOLrSfTsbRW8aptIu/O
	 2GK6GqHS4qiLYV/lh2BGet/jZZlbf2H+TuLHKBvrG/kXvj0mvtCb+BETqW0pw2hDuD4J4
	 hnQPVyvD7iso0J4mu15nPUiKibkidpZKJDY3ZdGeX0mKOGMbRTvXQ5wGtBaPbZMITBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=upUMfT8DbOBTQCuDKTsNk8jms4yW2BPNkmNOl3nnfzw=;
	b=bg681Bxw1vNXNlsWfNVbh+PLVBskTnO1+OhuHlZ8sWS1PhF9nSzTyt51Teezec1iRPT+
	 eyzNnvIQaZv5/1JnyBzhD4XsluWLlnYXNO9cnIYhVCCrMoBwhMUaMkiJAlD8cV4mz74Ms
	 9/mVg6Ny1sMKzciIGYdYuraCBQ2MHzwwP1P+Ww9542tQ+DxEWhfBjuVhseCmOo8vpR0vF
	 kdLRsYicIxcOao0nmMpNpUuGn50SatcSUE6ImN/RWO+jajBS9ua6H4HM5mNdkJ5uzX34m
	 pMjJw2uHP3lHqzakMXEm3WAMarpWrcO9IrqG5Lp/VXMBUQHsY0h1jJ4MMbOJUoHsfYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDxQq1Im;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD67E606A685
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 16:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD67E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDxQq1Im
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-980c4258105so2461836241.2
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 08:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870914; x=1798475714; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=upUMfT8DbOBTQCuDKTsNk8jms4yW2BPNkmNOl3nnfzw=;
        b=DDxQq1Imx41Bn2iCSc2GUZ+CLtf/twwwu0IK+RIIeP2edqI0FB7faG1K+rxlRpa8wf
         aIUlVbgm+uO3o31vtJhPng6IA/m9AaAGklCAQJk0iqn8DJnc+HcYuVIY5gNxv9+7PYGA
         Ryh/SKMRNH/EipJr+Wd4K7XNabqeqDiQLJa0FMWIIQ4ijWMEafu2mpS+jgJuGW+RyK3W
         5PnyDPHo0Rpb+5Dt8OA4DuFxIOTVIuhVyB5kHPcZ6ZvkAWcWBJck2V0vX6O2NHKgs+u+
         zSIDmb/I9QJajJnlsyX01x/heu/QuJTURZ37pkdrtNwhQsENmTXBzVns3rjGDo5fMoYA
         aOyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870914; x=1798475714;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upUMfT8DbOBTQCuDKTsNk8jms4yW2BPNkmNOl3nnfzw=;
        b=ceWmq2NBZn4FTNKGZwy/UobhxhNV6WaGawqQasW13pjR+pzn0YP/EPK/A7D1G3NdLZ
         I8PlYvpfXMTYja+bOYO0a7dqoD6isTuOMuTmC42dKHJzINUE2Su0dMxri4Y+GGjG+bEb
         YcEkUiOMyNfR6BW+EuQynjP5gjkkg2nKZSW1BDXYjimeWwhSti6pitmxonIxD0wdsitQ
         yWI6ls1nJKEcukupm8fnpSShfi9i76TiJkmKyt4YCOwEDjJ6w17o2X9hp3TEIVwGgGxk
         lrd9g+DpjFK1EVJhJ4Qm0KayyZSaO2WdFqxvJUaU+YxOf9M4Slsub/fjCU8xTR+vlJAb
         xMKA==
X-Forwarded-Encrypted: i=1; AL+hErHoxTuksemDab6f7uVs6V8LiKsQFRyWesPKeAFHfa5p1eQRqkRGozGfZtkC8f1MzAwI2NE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6rbuA07SqPfL1CF79sblANZqCnvR6medFJU1X9PhhVUDBqLVy
	mKnsLj70ALmUJYWd4QdLUKTOmZkmXK25yIZR+oFPlsWk4joHyP6yzC59
X-Gm-Gg: AZFdTZcntFitSusOcdzwF3qNzQtM/7F2+RYLZQYDgd67qQzUZQ2t+4ukBQOIzWmoUxS
	VmgDtoj2x6TucnZ07T0b8MtiUvn/uCKqy8ui98fN8V6B7VlC9GbnTyOVVYjK57P2gSBAibI4gFc
	jIo7LgzBgUNN6ghn2O51PXbauGT7dN92m10G0U8DAKakgdIoM4KzTAfeYcPiG1Q4jnlNLOBX6y4
	uTHutnLDsEbtJBP37h67pcJU6/g4l8DcDZxgLH4bdXF2BdLoCX9YfQirBgjMN1tnCuAHwXwTzR5
	R3lPqO1iBEs1mMPajKQWtC+w3SsYzoD/ezevIsJabTAFJ+ZmhD59e4/WPl5QdH/A6TECNrR+7O7
	H9iCZDOxlxJ4FCsqzpeOgxa/20mhqSye1rXFSETQgV9RabkInnbJXEk0qL+pp5xqx/Xp2g+AfDc
	fJLIERNQybneYK1m/X0o9KHGthHiHFW4exuHn4eW5Da0FZ3e91zcpKrak3eJHwIgqaBlRynNYlF
	ln2Oq60srp+0GkTmuEUayQRM4vbt6ABvsXy4DVsF1taSYhcAziaCvbYyO9F1jNiw4ezltKP7IPd
	jZq+vMrLakFUSh4qKzBcbcv7vR/IzMNRJKNbeLXzbFvON7ABji7/dPvbu+HWSR9SUfL7stxxffo
	P/nVEZ9C9N4vwS4Qd2HTAOAPBpX4GSxYl0MOFIXh0ajMQlEnfFdHZaNtE7Kn2JkWgyk900ZUrmw
	==
X-Received: by 2002:a05:6122:d2a:b0:5f0:50f2:769e with SMTP id 71dfb90a1353d-5f1d9f4d6cfmr2368320e0c.20.1797870913585;
        Mon, 21 Dec 2026 08:35:13 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm2245724e0c.6.2026.12.21.08.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:35:12 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 08:35:11 -0800
Message-Id: <DNQK1QG59ITZ.2VJ42Q8VNRIZ9@gmail.com>
Cc: "Christian Brauner" <brauner@kernel.org>, "Emil Tsalapatis"
 <emil@etsalapatis.com>, "Linux Kernel Mailing List"
 <linux-kernel@vger.kernel.org>, "Linux Next Mailing List"
 <linux-next@vger.kernel.org>, "Samuel Wu" <wusamuel@google.com>
Subject: Re: linux-next: manual merge of the bpf-next tree with the origin
 tree
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mark Brown" <broonie@kernel.org>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "bpf" <bpf@vger.kernel.org>, "Networking" <netdev@vger.kernel.org>
In-Reply-To: <ayk2M37Gf6Z4Bo1O@sirena.org.uk>
References: <ayk2M37Gf6Z4Bo1O@sirena.org.uk>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 21, 2026 at 02:22 PM Mark Brown <broonie@kernel.org> wrote:
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.

Thanks. The resolution is correct.
I already mentioned this conflict in the PR to Linus.
