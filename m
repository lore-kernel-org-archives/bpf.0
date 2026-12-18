Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619540;
	b=5NFPKGpa/go82bIW4/3YAYkwgAsHZpDXy3LLTd55jQ5COMKNl9V1P2VaGuz9pWvDl5oX
	 gEbTyzZcQGPj895tx2AJL/kiJnl+n6usjkv41ZEM55CcPBMp8OUbX/wEU0LBrZNPaleFF
	 OmrV/UWm4k9i5GjL4hUfj7mtwQeo+z36jiWEKqAu3eUyB06Ioh6XH0I9aqnLK6MjKVTqL
	 LlsY4lTlpTl0cnTjBHDt8Salv6PzYYSD/wdvbWHXtNAu9YnqrsI4n0RmZVpwXz8cDnOpi
	 a+O+Fo/g6qKeGzm3zxiu3a785MdO5WjVa0fm1gxbwEKRX2wZn65TxqtIP2UAkYW0+DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DBGTTUxiG2MDdvNzNpPZprFCLWez97KnvIUZPAyak8s=;
	b=09BdPrYgk4Md+B92djAqCE1KERclsyN2auCKtS74D9z7tzIzEBBS8QhnsSRYiM8LGRGd
	 QXNLVpa89P2cNdI4orlO/ldimEKp5aSdGfGH2CFfHTa7S25Fj4VFQcjHIce91udloWKK1
	 WQqnlwWC7HIhZtviLSMZv9YtQ0lb2zyJzwX+iTvT4Y3ZOFA882MKd+qQ1JSNP7am5rOEh
	 QgfdZcog2J+K503D1yoANxV/TXiH7Sb/Gx4so4gDMOGxsrJN7+Om3VHx2AChkB3VQiMxo
	 lE7U/6+bzsjx91KVdtJZC1AUFKqebaZ+ZzbmoOQXzsBu1ujFEED3lmGHujRLvWfCC6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=l69bWIfm;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81C0606A32F
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 18:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81C0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=l69bWIfm
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c566b9e2899so400587766b.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 10:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797619538; x=1798224338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DBGTTUxiG2MDdvNzNpPZprFCLWez97KnvIUZPAyak8s=;
        b=l69bWIfmFjo+4TdzrUAs3h0U9hZFPslauf6x6yapOKOP0nBYt25y+s327hFvQY/8so
         QhAaokWY7B1cQMIJDZMwHRkVO9SmniRpq0ooFcOuKXvnJR63l/i9pWhmDGiQXsRrHFwf
         fLh/hFDLm6lQqzbVV4wh4yKzf1uQLGOE2ustcvJ6E0nN17Dz2gIXHgGd0sSp58KEAZwR
         h2T9qoX02uXVBGz7n8sMl78xMP/mw7lNYmXFsOLyfh5du/vsGC+HBHbIfKSS7D/t+t5e
         pLzHraUlM6T/Ax/au+DOi69Bs++LqxzaHKFCzi72GVb8k8z+Gxa3BvrGgyKX+g6bmmtl
         cd4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619538; x=1798224338;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DBGTTUxiG2MDdvNzNpPZprFCLWez97KnvIUZPAyak8s=;
        b=JMaUg9RkhnR9osgH8jq6dSkeEFGf5EZp1xkNx7KvdJ9CFhogMYGDG2yxaVFUsxNuwm
         rxMRhQG2zNos5Rwo129Y3+rxT03LdU3lkhyEu6oIJ7m/4Xg4VDCiGiR5vH3hbcNtoneo
         rU00YoLe47kBnmGlLzW97vNor/68+ILes+KClD5dvM9rhYD5GbV0bsC2kIXnd+YmoYcx
         Zj9lTfahpcmP822Z4LxF/6pnCr0b4HBbN5Qmun1NfxKkPyeXPS6HVmlqrX2zLs1G1x31
         4KUnh2VSwV9KFvajKvB8U4xzHYd1YPI3xenFI6JybTxvbUN5wh5eT4hfysgNq2D+K7To
         F29w==
X-Gm-Message-State: AB4q+uHhW2nBk+P+0fsDjHTko0pFhq3j8tzRtgmoyh9UiiZFiKWn1XHC
	swkE6XQ95uGf6z2MrM9mmH4dr0BbITy2B/CFhYS2U5LB1xpkTj0b527WmEVOKAg4NANCaI2mknh
	b678o6kCk
X-Gm-Gg: AZFdTZe+lkqKefVUK5fdPC3IajiM0qr2tP126SHcMahyqZPA7hWMsdIpU6lzTaAdwli
	Xii/hbnNOxqqoXTGeFfdlW7JUZUkjfbTlst5vZ0z21TpTYGUDs3/R8omIHFdpsgYW0u1/GJENfK
	v/QjRM6IJWeaDSea7f0cIKuq4IYDbk3S83uHiHzYPUIs3I8i2e3BGFpIPUtDD+5xT8VM/BYi1M7
	zpnLc8yDfLjEbwT5K8GZB4iL/NCwHVR636xxqbGnP/vXa45stC6+2UBjYHGJDR1UIGbvUfwJzZC
	tov0Tmi/G+gQX/1UTyz3yfHuiv1tBostL+qOkpCb8rJDmXx2PTyG8S1zNf9NazKuSnuUOAwD0J0
	mMmtK0HcFjev6t/oTjB0taZOICnforMDmVxME2FNhLejpT49Uffi8nkLaLgwCDNwv/mCS44kMfK
	9GXR7kFX93FJzQAmTRFeeYWl4GuXurgBDgSlgWuscOW/QdxL2ofnPftnn4unp4SKPzV2LFNtAUr
	32cW2VfBIqu3G+wlioM2P16MRvAdts3ZX9cXPcg/HJ/iXZxzM5rUc/Pz+WaSGbqiZCPMySBwxjC
	quaWlPh+6WjeS43UbyAdoSh8oG/zBR34aGS/rFEVya9ShKrBfHPpYl7frTxDhu6P/+K9FvOlxSA
	mdvhnOyxYYCcXvqzBbs7TdlPvlrBVuu2D+ywnywecJawi3XDORbNiAobGLFgutHQZrwyTwB0HMu
	3jrTOPiRDyws+7iW7V36sctGabBLX7Ghv2v/yhrJEwePrI6sIrc6ky4P0D9R2ad4KdBJjJEfYyo
	KXPsRH9nwiKxDhedTtbXozPfCi/ps6T1MFnpNC/TDjeBrEDlAuOqEgtzzfn5bLNAJYJgdwbdjtI
	yqbaau6Wmch33dgo+emzKeNVi8YDVoTuNrI=
X-Received: by 2002:a17:907:7291:b0:c51:c6e1:3cf4 with SMTP id a640c23a62f3a-c56a326ffecmr496526766b.6.1797619538112;
        Fri, 18 Dec 2026 10:45:38 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599117b734sm15305866b.34.2026.12.18.10.45.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:45:37 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: bpf@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	posk@google.com,
	dsahern@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 0/3] bpf: lwt: fix IPIP and forwarded tunnel GSO in bpf_lwt_push_encap()
Date: Fri, 18 Dec 2026 19:45:28 +0100
Message-ID: <20261218184532.1340667-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

An lwt xmit program that pushes an IPv4 header over a TCP GSO packet
loses the packet in two cases:

1/3: the outer protocol IPPROTO_IPIP is refused with -EPROTONOSUPPORT,
since handle_gso_encap() matches IPPROTO_IP (0) instead.

2/3: on a forwarded packet that is a GSO IPIP or SIT packet already,
bpf_lwt_push_ip_encap() moves the inner transport header off the
innermost TCP header onto the middle IPv4 header, and
qdisc_pkt_len_segs_init() drops the packet as SKB_DROP_REASON_SKB_BAD_GSO
when that header's source address is below 80.0.0.0.

3/3 adds both cases to the lwt_ip_encap selftest. test_progs -t
lwt_ip_encap under QEMU: on bpf-next/master lwt_ip_encap_ipip/egress and
lwt_ip_encap_tunnel fail (1448 and 1428 of 5000 bytes received), with 1/3
only the tunnel case fails, with 1/3 and 2/3 all lwt_ip_encap tests pass.

Both go back to the commit that added GSO support to
bpf_lwt_push_encap(); as neither case has ever worked, they are sent
for bpf-next without Fixes: tags. 1/3 was found by the Sashiko review
of another series of mine, 2/3 while testing GSO of forwarded tunnel
packets.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  bpf: lwt: accept IPIP encapsulation of GSO packets
  bpf: lwt: keep the inner transport header of an encapsulated packet
  selftests/bpf: lwt_ip_encap: cover IPIP and a forwarded tunnel packet

 net/core/lwt_bpf.c                            |  15 ++-
 .../selftests/bpf/prog_tests/lwt_ip_encap.c   | 102 +++++++++++++++---
 .../selftests/bpf/progs/test_lwt_ip_encap.c   |  33 ++++++
 3 files changed, 133 insertions(+), 17 deletions(-)


base-commit: 769a1630fc9746702aacac6c5aed1c7e51529be0
-- 
2.53.0

