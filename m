Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992523;
	b=pQAToIle79HUGEqve0Cinl5rx83YLEXFNig6IbokndRzmAwwTdSoJRpfuggwmln0KQRK
	 BInrqZeJI6ivTgNL1jUXSL43PonRy7MeVVKa7ijWiO/lmqCvtPftnwLd74pyHlMclFhv9
	 UVFYXepDLPrFiie6CaEZCagkrzEa9VHiQ+pUsUams0jsUHt2mxLegbj40zdRWOdKvdhy4
	 r0M2e+MkHzQ1Oocl2rLa8IgHhDNCK787cDNE1hhhii2iPpROwpDR9z8tTv9HzFeN9xcEZ
	 TVbVE3gB0GOknL8wSarXNcsasb9aMVsJ2o3DBkaWZ+GnfQlDCgGVygRq//88Kwt7B8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wJ7R0eaa6oyZ/sJVv7CEuX38MF2HoKkJMl3DTGYpACc=;
	b=ScOJBJX/4hbOmwChkDYm25xm3btUJMMrupkwfp/gEoiuEXImIfr0i4KH3prYhqX3a2gZ
	 Ksrgp8nvk0j9At7gr5NrEHNufG34p6792O9mGIGxWzP/NWToTy1SuHpMC1wBfFSJt5hHt
	 Eg3QwDh/YgjfDwtwp4ot6Gzq/wGXGng9tr/4XYTSwHicQ02YGjJiUMeO1mNaxPQJh0reJ
	 ACSbCnJX+o5Ohv1Z8dTNzVFEv4kuvy4o6nAJpy1zo1wyFwrwRLDpnX8YrR20PHXXLNwO5
	 p0h6hw7A3ybV3mydJn3TYwaI5KFgNaOIAKhP0KpKZtF+kDNdtXu99awsJjYQL/msauw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=L7IrMu2r;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D39BA606A6BC
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D39BA606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=L7IrMu2r
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so10227295e9.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992521; x=1797597321; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wJ7R0eaa6oyZ/sJVv7CEuX38MF2HoKkJMl3DTGYpACc=;
        b=L7IrMu2ro4aoFmim9B6cgOHh/5AuW+M7BJKJcr7xtdiucqT0YAbuoGpT9nWyPcTO5G
         3qmz6Rg/vwH09JoBCHZlwS5nUOZVs8lMujKVwtssHUhjtbyxCed2WgFFZws28z9zyswv
         pOQS3NGr6zyowKSHohFKMBPzAzToSOJHSig8iF9cY2tZ+g5R+zdWu2aT2tW2kFYtjpx/
         Abh6A7lt0qofj+8zOB0QjwW3CMzK9AoDku8VEjvS97ggE0zIbWU/9Rp/qZ/zPCHPmjcJ
         kYK/pBRpPhaPp9vwgQM8RVK8dtaIj4rMQ+5QXI2XL80Pk52wie7JueVvL5jzjZvA6VlZ
         efwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992521; x=1797597321;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wJ7R0eaa6oyZ/sJVv7CEuX38MF2HoKkJMl3DTGYpACc=;
        b=bE9eII8H2LZOwL0pnOGHEYirzcz0eVtmefhT6BTzMtA8UeWZaWMVkKyAn6uZw7hLM2
         BS+J0qEDgDSAPBzUlixBsAjq9mw4kTa5emPXR3dK6IWQ2AVtHhA7Mdfa9CcZzsboLgDQ
         OvWz/pVJHzjD8kYG/2R9nIAD691W6y7OoHgEIMAp9nwP+tPUkSBBb2sGBtIzSU8lUQpp
         0Pp3W+7jtXux4/xV1txLMbDNCgjgvkZ2i/2WV/ahj/cli/IJhouUJ6Q+6WadZ7H7IgPu
         PghNgIcM68+STo8linsYnrm8UJE53UlKSHQCFwc2eJCIJL8MsGq9pAp88Mvo/lOkYq0Q
         7qTA==
X-Gm-Message-State: APuU4Z/No1lQ67B5fN6I6OYa6MCO7dWBTB0oKLHIvJluP84jldYYN6TD
	WMQjffqlIHE/Fy+8xV8BZGdRMt5p0CJlShDFSHQWHZqPsTcPPFVr/jDKVW7RmuKo4F8v6/zGX91
	21SB3lIU=
X-Gm-Gg: AZFdTZd9ABjPDbaN2vzcoMf7OG/Z5oPoW9DriQZon/ldnVPRcGeHogPszhBd9FFqjok
	Ac682D5RrJSxk/hfn7H6J88Zz8AlBPHc4PfD1rfsc0sH3IN/9F1mGV/v73/k1+lnNQsqIVNTuQk
	a4Q8ZdnJTn0Dex+1uJbBHD9z7Cgr2o2bah2s25fKQcZeylQ7i6pPtIh3Xucj6HNnwmnCa39x5Vh
	PEKAc3a+s4xrDDhC8TRnrQjbHBO3ADXmcRIaC4vrwlAhTsXyNOZBSRKma+8x0bQwtOkZf8iG85l
	4gCYnR7vpiYfMTvb93P8cwwuQgNtSOqwF2q88XbwkC/rDY5DqU0r23nsq2I7JgtmEFuUOb7ZSy6
	pZYuxLmHhTN3urSqCM/ScyAohlfi7kculKsfVaTcgp+xFzvLHfEd29LUcfM2ufJAdbAJNIN8ELS
	x5xpkolzE04JUGTi7DEoHMLW+mkyEPTKTwSg1GZcA/UnXcSvJvfIhLXJlFH1EpzDic2FXxDF6Lb
	igXQvMo7r0pZhiVITLTTYlIZwoaRHWQjyTRj5eGNmhk9jvHBvWz07BHV6RbOGHbjmoXMORcpybj
	vdxgOtvUQPPnw+jmZbhoJR0rkpopCKdiXfmBEw+dbDHPVDL70yw=
X-Received: by 2002:a05:600c:83cf:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bc27a0b6ecmr55665765e9.17.1796992521221;
        Fri, 11 Dec 2026 04:35:21 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc2a4960absm69180035e9.8.2026.12.11.04.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:20 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next 15/15] Documentation: bpf: describe XDP multi attachment
Date: Fri, 11 Dec 2026 14:30:44 +0200
Message-ID: <20261211123044.4037985-16-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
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

Document the attachment, ordering, verdict and query semantics of
BPF_XDP_INGRESS links, including how they interact with the legacy XDP
program.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
 Documentation/bpf/index.rst     |   1 +
 Documentation/bpf/xdp-multi.rst | 103 ++++++++++++++++++++++++++++++++
 2 files changed, 104 insertions(+)
 create mode 100644 Documentation/bpf/xdp-multi.rst

diff --git a/Documentation/bpf/index.rst b/Documentation/bpf/index.rst
index 638a00d42bc2..8a4bb28ecffa 100644
--- a/Documentation/bpf/index.rst
+++ b/Documentation/bpf/index.rst
@@ -34,6 +34,7 @@ that goes into great technical depth about the BPF Architecture.
    linux-notes
    other
    redirect
+   xdp-multi
 
 .. Links:
 .. _BPF and XDP Reference Guide: https://docs.cilium.io/en/latest/bpf/
diff --git a/Documentation/bpf/xdp-multi.rst b/Documentation/bpf/xdp-multi.rst
new file mode 100644
index 000000000000..9256b73d1637
--- /dev/null
+++ b/Documentation/bpf/xdp-multi.rst
@@ -0,0 +1,103 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+====================
+XDP multi attachment
+====================
+
+The ``BPF_XDP_INGRESS`` attach type lets several applications attach XDP
+programs to the receive path of one network device. Each attachment is a
+``BPF_LINK_TYPE_XDP`` multi link. The existing netlink and ``BPF_XDP`` link
+interfaces keep managing a single legacy program on the same device and mode.
+Their ``XDP_FLAGS_UPDATE_IF_NOEXIST`` and ``XDP_FLAGS_REPLACE`` flags only
+apply to the legacy program, and removing the legacy program leaves the multi
+links attached.
+
+Attaching
+=========
+
+Use ``BPF_LINK_CREATE`` with ``BPF_XDP_INGRESS`` and the device's ifindex.
+Set ``link_create.xdp.mode`` to ``XDP_FLAGS_SKB_MODE`` for generic XDP or
+``XDP_FLAGS_DRV_MODE`` for native XDP. The caller needs ``CAP_NET_ADMIN`` in
+the user namespace of the device's network namespace. Native mode requires a
+driver with XDP support. Stacked devices propagate the attachment to their
+lower devices in the same way as a legacy native program.
+
+A link is appended by default. ``BPF_F_BEFORE`` and ``BPF_F_AFTER`` place it
+relative to another multi link or program, given by ``relative_fd`` or, with
+``BPF_F_ID``, by ``relative_id``. Set ``BPF_F_LINK`` if the reference names a
+link. ``expected_revision`` rejects the request with ``ESTALE`` if the
+attachments changed since the revision was queried. Zero skips the check.
+
+``BPF_LINK_UPDATE`` replaces a link's program in place. A link is released
+with ``BPF_LINK_DETACH`` or when its last reference is dropped. A chain holds
+up to 63 links.
+
+Execution order
+===============
+
+Multi links run in their attached order, followed by the legacy program if
+one is attached. A program returns ``XDP_NEXT`` to continue with the next
+program. ``XDP_NEXT`` from the last multi link, with no legacy program,
+results in ``XDP_PASS``. Any other verdict ends the chain. Each program sees
+the packet geometry changes made by the programs before it.
+
+The legacy program keeps its original verdict semantics: whatever it returns
+is the final verdict, including a return value of ``XDP_NEXT``, which drivers
+treat as an invalid action.
+
+Native members and the legacy program must agree on fragment support. The
+first multi link fixes the fragment support of the chain until the last
+attachment is removed. Generic mode chains require linear packets, so they
+cannot be attached while TCP header-data split is enabled on the device, and
+header-data split cannot be enabled while one is attached.
+
+Unregistering the device detaches all multi links. Open or pinned links can
+still be inspected afterwards, but no longer report a device or mode.
+
+While multi links are attached, drivers run an internal chain program.
+Invalid-action warnings and XDP tracepoints raised by drivers report that
+program, which has no ID or name, rather than the program that returned the
+verdict. Attach ``fexit`` to a member program to see its verdicts.
+
+Query
+=====
+
+``BPF_PROG_QUERY`` with ``BPF_XDP_INGRESS`` reports the programs of a device
+in execution order, in the same format as tcx. ``query_flags`` selects the
+mode with ``XDP_FLAGS_SKB_MODE`` or ``XDP_FLAGS_DRV_MODE``. The legacy
+program, if attached, is the last entry and has ``BPF_XDP_LEGACY_PROG`` set in
+``prog_attach_flags``. Its link ID is the ID of the legacy ``BPF_XDP`` link, or
+zero for a netlink attachment.
+
+``revision`` changes when multi links are attached, detached or updated.
+Replacing the legacy program does not change it. It starts at one and
+restarts when the last attachment of the device and mode is removed.
+
+rtnetlink reports a mode as attached while it has multi links. The program
+ID attributes are only present for a legacy program, so a device with only
+multi links reports an attached mode without a program ID.
+
+``bpf_link_info.xdp.attach_type`` is ``BPF_XDP_INGRESS`` for a multi link and
+``BPF_XDP`` for a legacy link. ``bpf_link_info.xdp.mode`` is
+``XDP_FLAGS_SKB_MODE``, ``XDP_FLAGS_DRV_MODE`` or ``XDP_FLAGS_HW_MODE``, and
+zero once the link has no device. The link's fdinfo shows the same values.
+
+libbpf
+======
+
+``bpf_program__attach_xdp_multi()`` creates a multi link. ``mode`` selects
+``XDP_FLAGS_SKB_MODE`` or ``XDP_FLAGS_DRV_MODE``.
+
+.. code-block:: c
+
+    #include <bpf/libbpf.h>
+    #include <linux/if_link.h>
+
+    struct bpf_link *attach_first(struct bpf_program *prog, int ifindex)
+    {
+	    LIBBPF_OPTS(bpf_xdp_multi_opts, opts,
+			.flags = BPF_F_BEFORE,
+			.mode = XDP_FLAGS_DRV_MODE);
+
+	    return bpf_program__attach_xdp_multi(prog, ifindex, &opts);
+    }
-- 
2.47.3

