Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393523;
	b=b9d2jmjaa5VWInKBL9z/yUVoiIiJqpJ/IpcqyXx6U3gGyneDQsJs7AV940Jo4pjXyvLD
	 L/KJ7SDADrF7PZ/f56ipz+1LG+7hXlcgcEDSqSCKyWGYO/UHTudv9R30ofzQ86QVYVwb7
	 416kTkR0knlhJbI0Mw4+BilkUObVIXtRIqRZxGTDhGaL0SFxpe4esU40V6g1VrQQWf3OC
	 LjZOnqpCr8iqEMRa3csd8ffvBfFFvWmoTU5ivVP4wwapOKP3MSeGKl0ouvZ4MEJiK+heF
	 fIk+ElLAyq6y4oOxFi4k8ZxU9Qtves+fEitTqXbE5pSlW8s2DRoOSrKNhD2cJI61cZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mEW4i4oonWTwPmb0a03nwCWrEWVtoFx+0DuqbI9i6sA=;
	b=0fs53Rz/bkGUL6h1+ZIRU+E99sn3vmYVeNMgwMNW77ilp83JfYmwAZ5g+HvN/3kJ5ZOF
	 Lr5c6RIulsS3DfJpdkEqf2cXotTNnTRyy4RFPQMnvTTVjlfikDxT086AuMvyToCPV6HSM
	 w/J/fwMzMlOyoDoerDV5ON8hV2MZ/C4zWkEbK0wyryGHy6pGvfBsyym+wpwT02GnLw+bL
	 +cCkhdyKTBmGV2fTlGlv9Gzm9ElW9hE+H8nmXijt+0yAkndhu/4Xc8r0aiR0JOS8YTv3b
	 zxr1MIHSsuF5Qxi2gmPpmpfPTkW2DS/+2ZKlHebBY43nv8D/AS1dS/yiF3X3sjUfDkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nl2DobWr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6268606A322;
	Fri,  4 Dec 2026 14:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nl2DobWr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3A391F000C2;
	Fri,  4 Dec 2026 14:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393523;
	bh=mEW4i4oonWTwPmb0a03nwCWrEWVtoFx+0DuqbI9i6sA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Nl2DobWryes7lnq/u92NCo4MMw6juLvZ0BNm3Lm10se8VVtqr4nVc36gyolehNPMB
	 3mjo+VhYT1GsAbTcFtabtfkk98RlZQiwaDPFV9pP4No2ULFrlGSW93YatsZv0Ug65q
	 fWl4CMlZqo+TrFGe1M+1CFRGkjzPz3XlQozSTfSfOUvKJHocIj2pQXHnzk6IXvLJNk
	 kin+HThvHst+kAcnNSnawX8qmy9IZEJa2OdCuzyHHBFqJ9Hefe1B/HZSZ/rQA7ahp7
	 N8YV6piiMoth0ZUyN/DWdlu4vKVs5j+rOqOMWmkwAWT9w+QuxT74DdzaDRZhbzuFlR
	 JYULhxJbSL+yQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, andrew+netdev@lunn.ch, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 horms@kernel.org, sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com, michal.swiatkowski@linux.intel.com,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de
Subject: Re: [PATCH net v3 4/4] xsk: Keep the shared info of zero-copy
 buffers in kernel memory
In-Reply-To: <179638077906.3146.4204032299868924468@kernel.org>
References: <20261203095647.3448925-5-bjorn@kernel.org>
 <179638077906.3146.4204032299868924468@kernel.org>
Date: Fri, 04 Dec 2026 15:12:01 +0100
Message-ID: <87tsktyw26.fsf@all.your.base.are.belong.to.us>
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

netdev-bot+sashiko@kernel.org writes:

> [Severity: Low]
> Should the AF_XDP selftests be updated along with this layout change?

[...]

> Wouldn't these tests pass just the same if the kernel still reserved the
> tailroom?

They would, yes. They're conservative, so they pass on both layouts.
We'll add selftest update goes to net-next once this is in net, like
Maciej asked back in v2. It drops the old tailroom math and adds a
zero-copy bpf_xdp_adjust_tail() grow up to the end of the chunk, plus a
UMEM headroom above the old limit.


Bj=C3=B6rn
