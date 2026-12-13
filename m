Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199053;
	b=ATEaoAVulUJvau9x6qLCz3OQBdV4GAIBDbt5RrdhkZDSbzF3wHV8DMY4w0+V/LUfp0Ie
	 mW6RzUTEr9irfZ6Fs51e+ghL0lN6giE4JpYJOmLh4l3wM4eVETgXrMLNlpn2TBYH9Oj7l
	 kYkGLdbQ2QJtj/YqmfzIRoCWqirVpDIZXBiXj4+WTzgJlx/WTZGs48PnFIX639RvYGpQv
	 AtZPazego/ewFrkKaVBsJEQo+5H0CATazuSkIVAoh9D9C76l0lc1NlPqHz1smLL05Kfr2
	 y5REGN9BYudfSeksGBMIwj16pGX/T0O721nHKiKtU7PHzoBQrjzbyNTSsGwZjHxvFTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199053;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:DKIM-Signature:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:X-Authenticated-Id;
	bh=hUOVfaHxoJsHtAYepZGe+BEX4Zl1yarE1u/mYwHZ+Bk=;
	b=ZGdNtaToxZ+RDSu3jZ02avlCUHM+EiQPP8yppiaQevy16T0o4HTtux0D3iHTpFeJ2mF/
	 rzvZX5VEeBACYAVc47WUe54Mx/qfaAnGW+vowUwTuJ++ybsJEKAgiLGQZ/EC0ViNcb425
	 jFNWjRS16qPVlgI5Db/aadS9LbUq0PbzMEJcSjEEHj2s6uZB7mc5FaRX9biuKB7zesS9w
	 4X/APiG6VkLGDMZ7N35df8r9nkS0Z4K0iDN+O+qcX5iM326kRMN39s/0fhvLUUupxbSpE
	 muzWDJ8ZCF3OUMmOEy4HEHDqrN14M0+CQEotUDIzH18EsZHTrLAY8jBBH3c75Dv0Pig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=mDai5Zb5;
	arc=none smtp.remote-ip=136.175.108.202
Received: from mail-108-mta202.mxroute.com (mail-108-mta202.mxroute.com [136.175.108.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CF8606A329
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35CF8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=mDai5Zb5
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta202.mxroute.com (ZoneMTA) with ESMTPSA id 1a271691e0e000d084.018
 for <bpf@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 13 Dec 2026 21:57:24 +0000
X-Zone-Loop: a2d3c2e73421384c7385c5cd8e02c9c341eeaff510db
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References; bh=hUOVfaHxoJsHtAYepZGe+BEX4Zl1yarE1u/mYwHZ+Bk=; b=mDai5Zb51oHWFc
	fwghaaxBgdPMHFyw32GD9KVGGsr4+puYbQeakBbjBSTwqtSwkFJEWkWNO3UgFK6c5oQnysj4vQ+sw
	zKKtuKFbxNnnS0mwcm+ua68JzEXSLD+DxQVo3hY/PEnfCER+vZYulvXjZinp7vbpRpuMQKb0BTCsi
	WEv3of3gRdbKIfamCJ/WfgNh22SloPGs//BuOBAesJIxnayeZJ9ul5DTTBZIE140l/S1iOnkgoVVa
	3gwHfBGliUjnwilqkd7wH0KXt1TAurGcCwvaTBwWU3XYL9s9vQjZeN6uaJLujCs8MZmpJCDWOlK+q
	KKmSIbOViOFMsUxYUsDQ==;
From: valentin <valentin@devling.xyz>
To: Daniel Borkmann <daniel@iogearbox.net>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Alexei Starovoitov <ast@kernel.org>,
	bpf@vger.kernel.org
Cc: netdev@vger.kernel.org,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Qi Wu <shijing.wuqi@linux.alibaba.com>,
	Valentin D'Emmanuele <valentin@devling.xyz>
Subject: [PATCH bpf-next 0/3] bpf: Fewer and shorter RCU waits for tcx and netkit
Date: Sun, 13 Dec 2026 22:57:06 +0100
Message-ID: <20261213215709.286145-1-valentin@devling.xyz>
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
X-Authenticated-Id: valentin@devling.xyz

From: Valentin D'Emmanuele <valentin@devling.xyz>

Detaching a tcx or netkit program from a live device waits for a normal
RCU grace period under RTNL, and so does removing a device that has such
programs, once per device and direction. On an 8-vCPU KVM guest, closing
1,000 tcx links takes 6.2 s, and removing 1,000 TUN devices with a tcx
link each takes 6.6 s. Alexei asked whether tcx_entry_sync() and
netkit_entry_sync() should use synchronize_net() [1].

Patch 1 does that, and can be applied alone. Under RTNL the waits become
expedited: the 1,000 detaches take 15 ms and the removal 0.21 s, for one
IPI per wait to each CPU that is not idle.

Patches 2 and 3 drop the wait from the removal, where nothing needs it:
unregister_netdevice_many() already waits for readers for all its
devices at once. This saves one expedited grace period, and its IPIs,
for each device and direction that has programs; the TUN removal takes
0.18 s.

On a kernel with KASAN, lockdep and PROVE_RCU, the tc_links, tc_opts,
tc_netkit, tc_redirect, tc_change_tail, netns_cookie and dst_clear tests
of test_progs pass with the series, and nothing is reported when TUNs
with tcx programs are removed under traffic, netkit pairs with links are
removed, or a tc filter request holds clsact across the removal.

I wrote and tested this series with the help of an AI coding
assistant, and reviewed it myself.

[1] https://lore.kernel.org/all/DMV63QDBPR8M.OQPRTU7QTUUC@gmail.com/

Valentin D'Emmanuele (3):
  bpf: Use synchronize_net() in tcx_entry_sync() and netkit_entry_sync()
  netkit: Do not wait for a grace period in netkit_release_all()
  bpf, tcx: Do not wait for a grace period in tcx_uninstall()

 drivers/net/netkit.c | 7 +++++--
 include/net/tcx.h    | 2 +-
 kernel/bpf/tcx.c     | 9 ++++++++-
 3 files changed, 14 insertions(+), 4 deletions(-)


base-commit: 54e3802a0d7f58b8f0c0a79a58d01814961da899
-- 
2.53.0

