Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023683;
	b=HxUFbLaBF5pdI6CfTm/GF+FudWGuHDRMiuB2IHMN1GrIJsr5YXmuiy2W0cBHB7b/xJSu
	 0oFujk76+9ZnkWuuWrIsCbuvXdmgTW1ScyUu2BGaDCG9hoH9i5dZ9PZ9oV7PakUYv7xjQ
	 Lbko6eLfGs8Ksc5Jhvjtd92HDYCLHzq3OeIvOR9U5hCaHPKHi0NHkznmcdUKz/zcgzuLI
	 7yqEY/D8z3Q6uL8XxB/XDXsu3AJPf3cmi7BKrzFo5hYUyqHN5JrH15dibACUgS5A+PTS2
	 0d4uSorOIvH7aOERnYB/vJpyxRzmebBWy/xf2ZqZO1DwCWhjrTdOjvduU4tdTrqjP6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=xkqaMtGN4KmVtWuN9Udyu4znFiF1moLcp6UdffeoYk0=;
	b=mmeWbNpM6MdqCl6r2DhrmomGZjGxEQ9pEw4t4NEFutsdWHq+GdTO6QJPByjDQHeyzj/7
	 t4Bm8Ksd9Bc3L88IsLgxnd34X65C3tdlmwFoqqsGWhUkBzXVJVH2dwC7OECUuSQaCAJl1
	 Ul3wL21Vn2f9Gk46lFua1DM+vxi9JSQv1K+F862Zn7UNHfRKj43POqR5Ehuopd6cYo7iX
	 EYt2glvbI+ZIdrCIW8uFvjxXdRwAbp9St8koLWAJ1jLUdGPQexUsLIfwJNuDn0T3hhIst
	 31+K+BjpxHNwQbyFMVsr10BHLUkpZkzHFAnbXymh9MGj9GFrOqL4HgDVgecHE2C4V3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sFKwsgpk;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC40606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 21:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC40606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sFKwsgpk
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9906a5410f5so1010705241.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023682; x=1797628482; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xkqaMtGN4KmVtWuN9Udyu4znFiF1moLcp6UdffeoYk0=;
        b=sFKwsgpk0kK9nLXKn+agzob31/qN/9LepKlad4iDEFg6bBnWeTrQ5pP8D80XHhYhMs
         Mnu1oz6W1iexNy7Hr27NuWMhRjYCrtKt7s5XyoxBLcjep3rs4OWoCMC6Pv8JRsdjNlCI
         kWo/rmgE6PrmZDtNRP4//DchojoZe7IfW0qQ/Zfu/IxcXlw4UVuYJ11/+n5cE6zwsHKV
         gDzi4aU4aN2jbaT+hTgsRcssJ4P1SmPWtEdWdmZazA2FCXtF2bezNePJpKMFv570PP33
         5O4jMFGjOihLZ8btE90G7EONYc5TRknuZKe15TP6tEEdkSxObcMhQA1U6B/1lGaKZ2Ci
         J80g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023682; x=1797628482;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkqaMtGN4KmVtWuN9Udyu4znFiF1moLcp6UdffeoYk0=;
        b=uHFN4dzxptMiZs8GUoUZ2M6zHvBdkQxGkKw4X0WnKu01zqlU8cMVnH3BbQHxbwbngH
         cGfx7cLzMRCOTOSUJphUcatgKdzkfmYY4oIT7Jj3lg50S9jDKctRyZCcTMjPOm9GKKa2
         scBoY+0GGI3OrZOJ5CvNba/nnrbTMbH28n5MNlKzIdq+cF11KvfpAmKasep+zQlZj6KO
         4ihSKeh5kMiKB9t3kXck3NQiV2BJBUfznBYBhaPoMtulAHS2Wit7aFdZx1g+Wqc8z6Af
         kqcmJVfcSTokmUSdjKlgEQSkxeziVx7kPd6QC3DqUzdKPW0jJeYE9CQ1uDDbsg1NiwYF
         XdCQ==
X-Forwarded-Encrypted: i=1; AL+hErFkJj29/XI2KD7DFvXyysNe7xeqleLghvob4I68oC6Zr5zkICXGb/S8zU0/JzrZpiNOo6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpudCk6vSrQQU+kp+qhK6DYBZNbgKuNEbBrIK0/bPv9hge3AF4
	5hQ5yxaC48YhUjF+Cp0fz2QKxeYSGfw8IZRppxfyvQ1YzbVRHiigzEzK
X-Gm-Gg: AZFdTZcQ73jEz/JgctcK+U6pkwjCaUjOVZiWRGHuyBu8Er112BLlOY34Hj5HnkLhdXa
	+svmMEmqIm/hjTW0+zGlo85gmvP5qM4qCR5S1UAT3aoFvVivDv2cRL2P3yE/d3Mg4nidp8UCTRX
	I0MspB5cSOJeBrbv/bvD+RRb+vQdT8R9V4KKdEUlluTLWaPQ3MyYFALH7occWcEFNxzRC/MpctB
	wbiVBcLZLTeUfJsRJERNN5ITbHRgD2lOMItJseuYFU+izLuE+6/UAY/XBBuCw88kuCM1F080F7s
	zHeC2fkfbTIT7Ei/eOlhPk8qOJ4uPZN/Pu62ar4jhQ08RmleRBjQmxiwPSK4b3eiGuXc0gs/+7T
	69NICpGrCQEaUfXXcB0Z/R0ke+0cyo4XiiMVPaxYbnRj6pKdXUJhcGdhNeAe5jY1nQb8IL+UE+/
	gZlgn/md3n2VwPZ5s4NL3erV3Xm38S358lFp4rwx8zkN8FwX4ACOxkKaFCDe3pUTuVLFmOex+yV
	X3774/5E0cXQVwgKEO5UUwol6e6fTrDN+NsfNXVEAkx2FFnSs+xREGivIgxZWoI/xQnWKbYcbjL
	Qcjc9CfnltCUUMmkYc1t9m0b7zk4OzDvURSB515xsT8IE6aoltUboaAaAqOSAAXNV2xj/8xXk4V
	hK9VGmnDa5WETsRc+syLnN0oTwuHASzt3MxbxQIWshohnk6DVVaxpOr8=
X-Received: by 2002:a05:6102:41ab:b0:7db:28b7:b059 with SMTP id ada2fe7eead31-7db8705d98amr147378137.10.1797023682165;
        Fri, 11 Dec 2026 13:14:42 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2f23b1sm1248953241.10.2026.12.11.13.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:14:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 13:14:39 -0800
Message-Id: <DNI7Q9JEWZ0N.2N99E4SQKRC0C@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Mykola Lysenko" <mykolal@meta.com>, "Willem de Bruijn"
 <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next 02/15] net: track XDP activity through the
 installed program
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
In-Reply-To: <20261211123044.4037985-3-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org> <20261211123044.4037985-3-razor@blackwall.org>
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

On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> A later patch installs a wrapper program in the driver or in
> dev->xdp_prog, while the legacy program stays in dev->xdp_state. Use

This conflicts with Jakub's
commit f564749b3b26 ("net: record XDP programs propagated to lower devices")
in net-next. There netif_xdp_propagate() does this for a bond slave:

  dev_xdp_set_prog(dev, XDP_MODE_DRV, bpf->prog);

So the wrapper of the bond becomes the legacy prog of the slave.
The query in patch 10 will report it with prog ID 0.

Also dev_xdp_attach() in net-next refuses generic XDP on non-Ethernet
devices.
