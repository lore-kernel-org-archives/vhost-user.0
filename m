Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907601;
	b=cfRhJ8ra5ngakwOJaoF5mcJF6hdrvZpmdE891TNj/mZhU6SZ4JaZK2O1L26RiI2u5cx6
	 8fHiazIGa1GJ3/ngopvEdfBRd9uoFxijfdYA5XnuiUPrkLYOiQe8kBoBx6LGB4pem2Opy
	 AD9vGnK53o9YvWPkRlKtco7je4TKM4dKs8TaYaW+awKZeqWm9EjEj9nFxqYJBtV7Y4MWS
	 xTdsbj3Pp9iEai+pzYja5wdPYkKB7RJv6yPY00E4S8tnT2cRh/TmvOEG6Zbt2gygJOX3I
	 sDnZY/M4DwJaKTErQvsHQv5Sse6vgVBIQvByOToj9NDgjwft1ufzuLJKKojgQVzp+vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907601;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=fokGZhdx8odfw8VVe21KXWT9Y5fYFBtWJaDXXMuYMdY=;
	b=NbISB37tsuespNgwZf9qm33C9Vt4jPXDvCe4Nihb6kGyrbWrwBpnp4E0vwZxmpy7MAA4
	 sp+S6KCc56E7HcRLk57llKvY+qjA0Aka3KAtckx15oVdehIQ0YrsSqVjCWtbmUU+T8Mxk
	 9voJDY/CUglUVJPqYG6zaGsffHWW8x6CR5NEy0wHi0MgwB8zw+B1sL8oYmnok1p+lNefN
	 VQ69P/rn70fegyl1LnLuWD+xsFqD7AIqPH+efywZgGFlTdQlIyqSgd1/r3iACJZ8SAgZx
	 CNkiKM14bEBT097Lx2+w2zZ0K9+Oo0gmzuyRRD825BVJA3P0ks9Psn1shcOyAfRxxNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Z/evQdS9";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE45606A31A
	for <vhost-user@lists.linux.dev>; Thu, 10 Dec 2026 13:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z/evQdS9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796907601;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fokGZhdx8odfw8VVe21KXWT9Y5fYFBtWJaDXXMuYMdY=;
	b=Z/evQdS9aDnD/DT9uxgp6z38WjfUP4R7q0IJiOje8g4PHPPT7QT9A3l2zO50fxJq3LxH4+
	yRjNm0cxNr1zwBhc1c0vXRh3rCu3mYYteeiGT0V+EySpym7rxSb+O50XdtfvS/8hH+yKpg
	k53/6WOfnCLOBadYYMtVTMwI3guqtoQ=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-151-rWkYZ5DFPoqgCpyQJq3mVA-1; Thu,
 10 Dec 2026 12:59:55 +0000
X-MC-Unique: rWkYZ5DFPoqgCpyQJq3mVA-1
X-Mimecast-MFC-AGG-ID: rWkYZ5DFPoqgCpyQJq3mVA_1796907594
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5971A19100E3;
	Thu, 10 Dec 2026 12:59:53 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 876E31955F65;
	Thu, 10 Dec 2026 12:59:52 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Thu, 10 Dec 2026 16:59:06 +0400
Subject: [PATCH v8 10/22] docs/interop/vhost-user-gpu: fix DMABUF scanout
 description
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261210-issue-4848-v8-10-a95201970bb0@redhat.com>
References: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
In-Reply-To: <20261210-issue-4848-v8-0-a95201970bb0@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 vhost-user@lists.linux.dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1416;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=h3CEs8pN/FPWW/AxYHyRzaxvU5gfUAxl1YscrEz6cwU=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrGqIkb6kxIaEOxeWXJ000AoOk6kbOLe6u3Lbpk
 htTfUTtUqOJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCaxqiJAAKCRDa6OEJdZac
 5TcfD/wImibSVfybctkOeA573gEP4oj/teHLMdWBJkNM5m4bg+y4NtJ+HCRy081oq4EBsKOSQm/
 UFGtkzql6TijDnSvaPrlfa5u6+n0/yOtw08Oa0VNpiDMrpnareQTQJALEeeCCcgo4fTHhdyz14S
 3joBqyozeTgW0O/sqnqa1V4kxt5jt6HFJGTYsXCypLdj4OQOzjI3nhUVnD3QNNEQ69veo6NFXFE
 +C5dWdSyiu8Dn9HGNr1qqMI943WJAYn4shI8XU/K33T1X5wrWpdLoWge7GizcL32CwlNaPPLPe+
 /2Q7Wli6tbFJaUz03YZDxKGG+Ra6gXxUMWBtwO/W+372W1UzAfixLHHh3ZnTT/aS0b/Xnox/4YO
 /9ufmiPnS1YWXli24kRA5BCQ3wWXe0FiRk6BvUFjQm77pWT+EOLUu/mrRaNOL7hcQsLr6iSupkB
 ir4OkqSHRyBI+bGxmUbhavQUOqeamG95iI26wIyFzI305dwWv2dOPjUH2uhBTqpAi9c3oUU/WFq
 paiXnMEL5EmvdOcclJBCGP36Jm4Vg7YKE1dRnefVz7ksIpa0Jp/+Mo/Ki6+nDIRAXXbBzQD4rQS
 DihF3qu1eHFPNZj5oNeOTvx2Xt0AA3BdOSerjiO/s5k70a55X0VnJvjXR25XTWBMcAwhqOag7w3
 TPmmC/Sveah5M1g==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: KC_OVN3QkcdRFqbIBVMI7KCgtqTIH6Jx6z2G5QiCX1k_1796907594
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Fix the fdh field name in the VhostUserGpuDMABUFScanout table. Add the
dmabuf_scanout2 member that was missing from the VhostUserGpuMsg
structure.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 docs/interop/vhost-user-gpu.rst | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
index 3035822d05c5..6e65a1b78741 100644
--- a/docs/interop/vhost-user-gpu.rst
+++ b/docs/interop/vhost-user-gpu.rst
@@ -110,7 +110,7 @@ VhostUserGpuDMABUFScanout
 ^^^^^^^^^^^^^^^^^^^^^^^^^
 
 +------------+---+---+---+---+-----+-----+--------+-------+--------+
-| scanout-id | x | y | w | h | fdw | fwh | stride | flags | fourcc |
+| scanout-id | x | y | w | h | fdw | fdh | stride | flags | fourcc |
 +------------+---+---+---+---+-----+-----+--------+-------+--------+
 
 :scanout-id: ``u32``, the scanout configuration to set
@@ -164,6 +164,7 @@ In QEMU the vhost-user-gpu message is implemented with the following struct:
           VhostUserGpuScanout scanout;
           VhostUserGpuUpdate update;
           VhostUserGpuDMABUFScanout dmabuf_scanout;
+          VhostUserGpuDMABUFScanout2 dmabuf_scanout2;
           VhostUserGpuEdidRequest edid_req;
           struct virtio_gpu_resp_edid resp_edid;
           struct virtio_gpu_resp_display_info display_info;

-- 
2.56.1.663.g77904e546de3

